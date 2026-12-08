import '../../../admin_dashboard/presentation/pages/admin_dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_enums.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/services/auth_session_service.dart';
import '../../../../core/services/cook_session_service.dart';
import '../../../../core/services/notifications_service.dart';
import '../../../../core/features/features_flags.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/utils/routing/routing.dart';
import '../../../../core/widgets/clay/clay.dart';
import '../../../../core/navigation/main_tabs.dart';
import '../../../collab_containers/domain/container_sharing_service.dart';
import '../../../forum/presentation/open_forum_thread.dart';
import '../../../recipe_books/domain/entities/recipe_book_entity.dart';
import '../../../my_recipes/domain/repositories/recipes_repository.dart';
import '../../../my_recipes/presentation/pages/recipe_details_page.dart';
import '../../../my_recipes/presentation/pages/cook_mode_page.dart';
import '../../../my_recipes/presentation/cook_mode_entry.dart';
import '../../../my_recipes/domain/entities/recipe_entity.dart';
import '../../../recipe_sharing/domain/entities/share_invite_entity.dart';
import '../../../recipe_sharing/domain/repositories/recipe_sharing_repository.dart';
import '../../../recipe_sharing/domain/usecases/get_share_invites_usecase.dart';
import '../../../recipe_sharing/domain/usecases/respond_to_share_invite_usecase.dart';
import '../../../shared_recipes/domain/repositories/shared_recipes_repository.dart';
import '../../../shared_recipes/domain/usecases/refresh_saved_copy_usecase.dart';
import '../../domain/entities/app_notification_entity.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../../domain/usecases/mark_notification_read_usecase.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../../grocery_list/data/datasources/active_grocery_list_store.dart';
import '../../../grocery_list/domain/entities/grocery_list_entity.dart';
import '../../domain/notification_action.dart';
import '../notification_action_runner.dart';

/// The inbox. The list itself is live through [NotificationsService]; the
/// pending invites are fetched here so a share can be answered in place.
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  /// Invite id → invite, for the ones still awaiting an answer.
  Map<String, ShareInviteEntity> _pending = const {};
  bool _busy = false;

  /// Swiped away but not yet gone from the stream: the delete is a round
  /// trip, and a rebuild in between (a cook timer ticking) would draw the
  /// dismissed row again. Pruned once the stream no longer carries the id.
  final _dismissed = <String>{};
  bool _opening = false;

  /// Read once, up front: the calls below run after awaits, by which time
  /// the page may have been left and its context with it.
  late final NotificationsRepository _notifications;
  late final RecipeSharingRepository _sharing;

  String get _uid => AuthSessionService().user?.uid ?? '';

  @override
  void initState() {
    super.initState();
    _notifications = context.read<NotificationsRepository>();
    _sharing = context.read<RecipeSharingRepository>();
    _loadPending();
    // The list is live, the invites behind its share items are not: one
    // that arrived while the inbox was open drew as already answered (no
    // invite to accept) until a pull. A share item not seen by the last
    // read re-reads them.
    NotificationsService().items.addListener(_onItems);
  }

  @override
  void dispose() {
    NotificationsService().items.removeListener(_onItems);
    super.dispose();
  }

  /// Invite ids of the share items present at the last pending read.
  var _seenInviteIds = const <String>{};
  bool _reloadingPending = false;

  /// The last read of the pending invites failed (offline when the inbox
  /// opened): an invite row then can't tell answered from unknown, and
  /// "already handled" with no buttons read as gone for good.
  bool _pendingFailed = false;

  Set<String> _inviteIdsOf(List<AppNotificationEntity> items) => {
    for (final i in items)
      if (i.type == AppNotificationType.shareInvite) ?i.inviteId,
  };

  /// Bumped by every pending read: a pull and a listener reload can be out
  /// together, and the older answer must not land over the newer one.
  int _pendingGeneration = 0;

  void _onItems() {
    if (_reloadingPending || !mounted) return;
    final current = _inviteIdsOf(NotificationsService().items.value);
    if (current.difference(_seenInviteIds).isEmpty) return;
    _reloadingPending = true;
    _loadPending().then((ok) {
      _reloadingPending = false;
      // An invite that arrived during the read was skipped above; look
      // again. Not after a failure: that would retry in a tight loop.
      if (ok) _onItems();
    });
  }

  /// False when the read failed.
  Future<bool> _loadPending() async {
    final generation = ++_pendingGeneration;
    final seen = _inviteIdsOf(NotificationsService().items.value);
    try {
      final invites = await GetShareInvitesUseCase(_sharing).incoming(_uid);
      if (mounted && generation == _pendingGeneration) {
        setState(() {
          _pending = {for (final i in invites) i.id: i};
          _seenInviteIds = seen;
          _pendingFailed = false;
        });
      }
      return true;
    } catch (e) {
      debugPrint('Pending invites load failed: $e');
      if (mounted && generation == _pendingGeneration) {
        setState(() => _pendingFailed = true);
      }
      return false;
    }
  }

  Future<void> _markRead(AppNotificationEntity item) async {
    if (item.read) return;
    try {
      await MarkNotificationReadUseCase(_notifications)(_uid, item.id);
    } catch (e) {
      debugPrint('Mark read failed: $e');
    }
  }

  Future<void> _respond(
    AppNotificationEntity item,
    ShareInviteEntity invite, {
    required bool accept,
  }) async {
    // A second tap before the rebuild greys the control out.
    if (_busy) return;
    final useCase = RespondToShareInviteUseCase(
      sharing: _sharing,
      recipes: context.read<RecipesRepository>(),
    );
    final containers = context.read<ContainerSharingService>();
    setState(() => _busy = true);
    try {
      if (accept) {
        switch (invite.kind) {
          case CollabKind.recipe:
            final local = await useCase.accept(invite);
            await _markRead(item);
            if (!mounted) return;
            _toast(t.sharing.accepted);
            context.pushNamed(
              Routing.recipeDetails,
              extra: RecipeDetailsArgs(recipe: local),
            );
          case CollabKind.book:
            final book =
                await containers.accept(invite, uid: _uid) as RecipeBookEntity;
            await _markRead(item);
            if (!mounted) return;
            _toast(t.sharing.acceptedBook);
            context.pushNamed(Routing.bookDetails, extra: book.id);
          case CollabKind.mealPlan:
            await containers.accept(invite, uid: _uid);
            await _markRead(item);
            if (!mounted) return;
            _toast(t.sharing.acceptedPlan);
            // The planner is a tab, not a route: leave the inbox and land
            // on it.
            Navigator.of(context).maybePop();
            MainTabs.index.value = MainTabs.mealPlan;
            // On the way out: nothing here to reload.
            return;
          case CollabKind.groceryList:
            final list =
                await containers.accept(invite, uid: _uid) as GroceryListEntity;
            // The groceries tab opens on the list last chosen on this
            // device: make it this one before landing there.
            await HiveActiveGroceryListStore.instance.write(list.id);
            await _markRead(item);
            if (!mounted) return;
            _toast(t.sharing.acceptedList);
            Navigator.of(context).maybePop();
            MainTabs.index.value = MainTabs.groceries;
            return;
          case CollabKind.household:
            // Never an invite: a household is joined by code.
            break;
        }
      } else {
        if (invite.kind == CollabKind.recipe) {
          await useCase.decline(invite);
        } else {
          await containers.decline(invite);
        }
        await _markRead(item);
        if (mounted) _toast(t.sharing.declined);
      }
      await _loadPending();
    } catch (e) {
      debugPrint('Invite response failed: $e');
      if (!mounted) return;
      if (RecipeSharingRepository.isCollabMissing(e)) {
        // The invite was closed on the way: nothing left to answer here.
        _fail(t.sharing.collabMissing);
        await _markRead(item);
        if (mounted) await _loadPending();
      } else if (RecipeSharingRepository.isAcceptQueued(e)) {
        // No answer from the server in time: the accept is queued and the
        // copy follows with the next refresh online. Answered, as far as
        // this inbox is concerned — the invite is no longer pending.
        _fail(t.sharing.acceptQueued);
        await _markRead(item);
        if (mounted) await _loadPending();
      } else {
        _fail(t.sharing.acceptFailed);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// The author changed a post this account saved: take the new version
  /// (and show it), or keep the copy as it is.
  Future<void> _refreshCopy(AppNotificationEntity item) async {
    // A second tap before the rebuild greys the control out.
    if (_busy) return;
    final sharedId = item.sharedId;
    if (sharedId == null) return;
    setState(() => _busy = true);
    try {
      final updated = await RefreshSavedCopyUseCase(
        shared: context.read<SharedRecipesRepository>(),
        recipes: context.read<RecipesRepository>(),
        // A copy that sits in a shared book is a shared recipe of this
        // account's: the new version goes to its document too, or the
        // other members keep the old one.
        sharing: _sharing,
      )(sharedId, viewerUid: _uid);
      await _markRead(item);
      if (!mounted) return;
      if (updated == null) {
        _fail(t.notifications.recipeGone);
        return;
      }
      _toast(t.notifications.refreshed);
      context.pushNamed(
        Routing.recipeDetails,
        extra: RecipeDetailsArgs(recipe: updated),
      );
    } catch (e) {
      debugPrint('Refresh saved copy failed: $e');
      if (mounted) _fail(t.common.error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _keepCopy(AppNotificationEntity item) async {
    await _markRead(item);
    if (mounted) _toast(t.notifications.keptCopy);
  }

  Future<void> _delete(AppNotificationEntity item) async {
    try {
      await _notifications.delete(_uid, item.id);
    } catch (e) {
      debugPrint('Delete notification failed: $e');
      // Still on the server, so still counted on the bell: back into the
      // list rather than hidden here and back on the next open.
      if (!mounted) return;
      setState(() => _dismissed.remove(item.id));
      _fail(t.common.error);
    }
  }

  Future<void> _deleteAll() async {
    if (NotificationsService().items.value.every(
      (i) => _dismissed.contains(i.id),
    )) {
      return;
    }
    final ok = await AppDialog.warning(
      title: t.notifications.deleteAll,
      message: t.notifications.deleteAllBody,
      confirmLabel: t.common.delete,
      cancelLabel: t.common.cancel,
      destructive: true,
    ).show(context);
    if (ok != true || !mounted) return;
    try {
      await AppDialog.busy(
        context,
        () => _notifications.deleteAll(_uid),
      );
    } catch (e) {
      debugPrint('Delete all notifications failed: $e');
      if (mounted) _fail(t.common.error);
    }
  }

  /// A word in passing, gone on its own.
  void _toast(String message) =>
      AppDialog.success(message: message).notify(context);

  /// Something to read before going on.
  void _fail(String message) => AppDialog.error(message: message).show(context);

  @override
  Widget build(BuildContext context) {
    return ClayScaffold(
      // The timers are listed in the body below; no banner on top as well.
      showCookTimers: false,
      // The bin is greyed out with nothing to delete: a tap there used to ask
      // to delete "all" of nothing.
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(68), // ClayTopAppBar's own
        child: ValueListenableBuilder<List<AppNotificationEntity>>(
          valueListenable: NotificationsService().items,
          builder: (context, all, _) => ClayTopAppBar(
            title: t.notifications.title,
            leadingIcon: Icons.arrow_back_rounded,
            onLeadingTap: () => Navigator.of(context).maybePop(),
            trailingIcon: Icons.delete_sweep_rounded,
            trailingTooltip: t.notifications.deleteAll,
            onTrailingTap: all.any((i) => !_dismissed.contains(i.id))
                ? _deleteAll
                : null,
          ),
        ),
      ),
      body: ValueListenableBuilder<List<AppNotificationEntity>>(
        valueListenable: NotificationsService().items,
        builder: (context, all, _) {
          _dismissed.removeWhere((id) => !all.any((i) => i.id == id));
          final items = [
            for (final i in all)
              if (!_dismissed.contains(i.id)) i,
          ];
          return AnimatedBuilder(
            animation: CookSessionService(),
            builder: (context, _) {
              // Cooking in progress is the first thing here, inbox or no
              // inbox: it is the way back into cook mode after leaving it.
              // One card per recipe being cooked.
              final cooking = CookSessionService().sessions;
              return RefreshIndicator(
                onRefresh: _loadPending,
                color: AppColors.primary,
                child: items.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(AppSpacing.marginMobile),
                        children: [
                          for (final s in cooking) ...[
                            _CookSessionCard(session: s),
                            const SizedBox(height: AppSpacing.sm),
                          ],
                          if (cooking.isNotEmpty)
                            const SizedBox(height: AppSpacing.md),
                          ClayEmptyState(
                            icon: Icons.notifications_none_rounded,
                            message: t.notifications.empty,
                          ),
                        ],
                      )
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(AppSpacing.marginMobile),
                        // The cooking card when there is one, then the "mark all
                        // read" row, then the items, each swipeable away.
                        itemCount: items.length + 1 + cooking.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, index) {
                          if (index < cooking.length) {
                            return _CookSessionCard(session: cooking[index]);
                          }
                          index -= cooking.length;
                          if (index == 0) {
                            return Row(
                              children: [
                                // The switches for what reaches this inbox, one
                                // tap away from it.
                                TextButton.icon(
                                  onPressed: () => context.pushNamed(
                                    Routing.notificationSettings,
                                  ),
                                  icon: const Icon(
                                    Icons.tune_rounded,
                                    size: 18,
                                  ),
                                  label: Text(t.notifications.settings),
                                ),
                                const Spacer(),
                                TextButton.icon(
                                  onPressed: _markAllRead,
                                  icon: const Icon(
                                    Icons.done_all_rounded,
                                    size: 18,
                                  ),
                                  label: Text(t.notifications.markAllRead),
                                ),
                              ],
                            );
                          }
                          final item = items[index - 1];
                          return Dismissible(
                            key: ValueKey(item.id),
                            direction: DismissDirection.endToStart,
                            onDismissed: (_) {
                              setState(() => _dismissed.add(item.id));
                              _delete(item);
                            },
                            background: Container(
                              alignment: AlignmentDirectional.centerEnd,
                              padding: const EdgeInsetsDirectional.only(
                                end: AppSpacing.md,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.errorContainer,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.md,
                                ),
                              ),
                              child: Icon(
                                Icons.delete_rounded,
                                color: AppColors.onErrorContainer,
                              ),
                            ),
                            child: _card(item),
                          );
                        },
                      ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _card(AppNotificationEntity item) {
    if (item.type == AppNotificationType.sharedRecipeUpdated) {
      return _updatedCard(item);
    }
    if (item.type == AppNotificationType.forumReply) {
      return _forumReplyCard(item);
    }
    if (item.type == AppNotificationType.adminReply ||
        item.type == AppNotificationType.adminMessage) {
      return _adminCard(item);
    }
    if (item.type == AppNotificationType.adminTicket) {
      return _ticketCard(item);
    }
    final invite = item.inviteId == null ? null : _pending[item.inviteId];
    final roleText = item.role == CollabRole.editor
        ? t.notifications.asEditor
        : t.notifications.asViewer;

    return ClayCard(
      radius: AppRadius.md,
      padding: const EdgeInsets.all(AppSpacing.md),
      color: item.read ? null : AppColors.primaryFixed,
      onTap: () => _markRead(item),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            switch (item.kind) {
              CollabKind.book => t.notifications.sharedBook(
                name: item.fromName ?? '',
                recipe: item.recipeTitle ?? '',
              ),
              CollabKind.mealPlan => t.notifications.sharedPlan(
                name: item.fromName ?? '',
                recipe: item.recipeTitle ?? '',
              ),
              CollabKind.groceryList => t.notifications.sharedList(
                name: item.fromName ?? '',
                recipe: item.recipeTitle ?? '',
              ),
              CollabKind.recipe ||
              CollabKind.household => t.notifications.sharedRecipe(
                name: item.fromName ?? '',
                recipe: item.recipeTitle ?? '',
              ),
            },
            style: AppTextStyles.bodyMd,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            roleText,
            style: AppTextStyles.labelSm.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (invite != null)
            Row(
              children: [
                Expanded(
                  child: ClayButton(
                    label: t.sharing.accept,
                    icon: Icons.check_rounded,
                    expanded: true,
                    onPressed: _busy
                        ? null
                        : () => _respond(item, invite, accept: true),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                TextButton(
                  onPressed: _busy
                      ? null
                      : () => _respond(item, invite, accept: false),
                  child: Text(
                    t.sharing.decline,
                    style: AppTextStyles.labelMd.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ),
              ],
            )
          else
            Text(
              // Pull to refresh reads them again.
              _pendingFailed
                  ? t.common.loadFailed
                  : t.notifications.alreadyHandled,
              style: AppTextStyles.labelSm.copyWith(color: AppColors.outline),
            ),
        ],
      ),
    );
  }
}

extension on _NotificationsPageState {
  /// Someone replied in a thread of this account's, or one it joined. A tap
  /// opens the thread on that reply; the row is marked read on the way.
  Widget _forumReplyCard(AppNotificationEntity item) {
    final post = item.postTitle ?? '';
    final name = item.fromName ?? '';
    return ClayCard(
      radius: AppRadius.md,
      padding: const EdgeInsets.all(AppSpacing.md),
      color: item.read ? null : AppColors.primaryFixed,
      onTap: () => _openThread(item),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.forum_rounded, size: 18, color: AppColors.primary),
              const SizedBox(width: AppSpacing.base),
              Expanded(
                child: Text(
                  item.onMyPost
                      ? t.notifications.forumReplyOnMyPost(
                          name: name,
                          post: post,
                        )
                      : t.notifications.forumReplyOnThread(
                          name: name,
                          post: post,
                        ),
                  style: AppTextStyles.bodyMd,
                ),
              ),
            ],
          ),
          if (item.excerpt case final excerpt? when excerpt.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              excerpt,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.labelMd.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: _busy ? null : () => _openThread(item),
              icon: const Icon(Icons.open_in_new_rounded, size: 16),
              label: Text(t.notifications.openThread),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openThread(AppNotificationEntity item) async {
    final postId = item.postId;
    if (postId == null || postId.isEmpty || _opening) return;
    _opening = true;
    try {
      await _markRead(item);
      if (!mounted) return;
      await openForumThread(context, postId: postId, replyId: item.replyId);
    } finally {
      _opening = false;
    }
  }

  Future<void> _markAllRead() async {
    try {
      await MarkNotificationReadUseCase(_notifications).all(_uid);
    } catch (e) {
      debugPrint('Mark all read failed: $e');
      if (mounted) _fail(t.common.error);
    }
  }

  /// A word from the administrator: the answer to a support message (with
  /// the message it answers quoted) or an announcement to everyone.
  Widget _adminCard(AppNotificationEntity item) {
    final isReply = item.type == AppNotificationType.adminReply;
    final title = isReply
        ? t.notifications.adminReply
        : (item.title?.trim().isNotEmpty == true
              ? item.title!.trim()
              : t.notifications.adminMessage);
    // An answer opens the conversation it belongs to, when the chat is on;
    // otherwise (or for an announcement) a tap only marks it read.
    final conversation = isReply && FeaturesFlags.supportChat.isEnabled
        ? item.feedbackId
        : null;
    return ClayCard(
      radius: AppRadius.md,
      padding: const EdgeInsets.all(AppSpacing.md),
      color: item.read ? null : AppColors.primaryFixed,
      onTap: () {
        _markRead(item);
        if (conversation != null) {
          context.pushNamed(Routing.supportChat, extra: conversation);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isReply ? Icons.support_agent_rounded : Icons.campaign_rounded,
                size: 18,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.base),
              Expanded(child: Text(title, style: AppTextStyles.bodyMd)),
            ],
          ),
          if (isReply && item.feedbackExcerpt != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              t.notifications.adminReplyQuote(excerpt: item.feedbackExcerpt!),
              style: AppTextStyles.labelSm.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          SelectableText(item.message ?? '', style: AppTextStyles.bodyMd),
          // Where the message leads: the paywall, a screen or a link.
          if (!isReply &&
              item.action != null &&
              notificationActionsEnabled) ...[
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ClayButton(
                label: notificationActionLabel(item.action!),
                icon: switch (item.action!.kind) {
                  NotificationActionKind.paywall =>
                    Icons.workspace_premium_rounded,
                  NotificationActionKind.screen => Icons.arrow_forward_rounded,
                  NotificationActionKind.url => Icons.open_in_new_rounded,
                },
                onPressed: () {
                  _markRead(item);
                  runNotificationAction(GoRouter.of(context), item.action!);
                },
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// For an administrator: a support conversation opened, or a new line in
  /// one. A tap opens the dashboard on its tickets tab.
  Widget _ticketCard(AppNotificationEntity item) {
    final name =
        (item.title?.trim().isNotEmpty == true
            ? item.title!.trim()
            : item.fromName) ??
        '';
    return ClayCard(
      radius: AppRadius.md,
      padding: const EdgeInsets.all(AppSpacing.md),
      color: item.read ? null : AppColors.primaryFixed,
      onTap: () {
        _markRead(item);
        context.pushNamed(
          Routing.adminDashboard,
          extra: AdminDashboardTab.tickets.index,
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.support_agent_rounded,
                size: 18,
                color: AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.base),
              Expanded(
                child: Text(
                  item.followUp
                      ? t.notifications.adminTicketFollowUp(name: name)
                      : t.notifications.adminTicketNew(name: name),
                  style: AppTextStyles.bodyMd,
                ),
              ),
            ],
          ),
          if (item.message?.trim().isNotEmpty == true) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              item.message!.trim(),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.bodyMd,
            ),
          ],
        ],
      ),
    );
  }

  Widget _updatedCard(AppNotificationEntity item) {
    return ClayCard(
      radius: AppRadius.md,
      padding: const EdgeInsets.all(AppSpacing.md),
      color: item.read ? null : AppColors.primaryFixed,
      onTap: () => _markRead(item),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.notifications.recipeUpdated(
              name: item.fromName ?? '',
              recipe: item.recipeTitle ?? '',
            ),
            style: AppTextStyles.bodyMd,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            t.notifications.recipeUpdatedHint,
            style: AppTextStyles.labelSm.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          if (!item.read) ...[
            const SizedBox(height: AppSpacing.sm),
            // Stacked, not side by side: the two labels together are wider
            // than a phone card.
            ClayButton(
              label: t.notifications.refreshCopy,
              icon: Icons.sync_rounded,
              expanded: true,
              onPressed: _busy ? null : () => _refreshCopy(item),
            ),
            const SizedBox(height: AppSpacing.xs),
            Center(
              child: TextButton(
                onPressed: _busy ? null : () => _keepCopy(item),
                child: Text(
                  t.notifications.keepCopy,
                  style: AppTextStyles.labelMd.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// "You are in the middle of cooking": the recipe, the step, every running
/// timer with its bar, and the two ways out — back into cook mode exactly
/// where it was, or ending it for good.
class _CookSessionCard extends StatelessWidget {
  final CookSession session;

  const _CookSessionCard({required this.session});

  @override
  Widget build(BuildContext context) {
    final service = CookSessionService();
    // The list above rebuilds on every tick of the service; a session that
    // ended between two frames just draws nothing.
    if (service.session(session.id) == null) return const SizedBox.shrink();
    return _body(context, service, session.recipe, session.activeTimers);
  }

  Widget _body(
    BuildContext context,
    CookSessionService service,
    RecipeEntity recipe,
    List<MapEntry<int, CookTimer>> timers,
  ) {
    // The plain light card, not the active (primary-tinted) one: the rows
    // and buttons inside carry the colour, and the clock has to stay legible.
    return ClayCard(
      radius: AppRadius.md,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primaryFixed,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.local_fire_department_rounded,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.cookMode.inProgress, style: AppTextStyles.bodyLg),
                    Text(
                      t.cookMode.inProgressBody(
                        recipe: recipe.title,
                        n: '${session.stepIndex + 1}',
                        total: '${recipe.steps.length}',
                      ),
                      style: AppTextStyles.labelMd.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (timers.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            for (final entry in timers)
              CookTimerRow(step: entry.key + 1, timer: entry.value),
          ],
          const SizedBox(height: AppSpacing.gutter),
          Row(
            children: [
              Expanded(
                child: ClayButton(
                  label: t.cookMode.resumeCooking,
                  icon: Icons.play_arrow_rounded,
                  expanded: true,
                  onPressed: () => openCookMode(context, recipe),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: ClayButton(
                  label: t.cookMode.endCooking,
                  icon: Icons.stop_rounded,
                  expanded: true,
                  destructive: true,
                  onPressed: () => service.finish(session.id),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
