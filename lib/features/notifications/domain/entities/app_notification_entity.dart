import '../../../../core/constants/app_enums.dart';
import '../notification_action.dart';

/// An in-app notification. The push a device receives is a mirror of one of
/// these, sent by the Cloud Function when the document is created.
class AppNotificationEntity {
  final String id;
  final AppNotificationType type;
  final String fromUid;
  final String? fromName;
  final String? inviteId;
  final String? collabId;
  final String? recipeTitle;
  final CollabRole? role;

  /// What a share invite is for; older items carry none and are recipes.
  final CollabKind kind;

  /// The community post, for [AppNotificationType.sharedRecipeUpdated].
  final String? sharedId;

  /// The administrator's words, for [AppNotificationType.adminReply] (with
  /// the opening of the message it answers) and
  /// [AppNotificationType.adminMessage] (with its [title]).
  final String? message;
  final String? feedbackExcerpt;

  /// The support conversation an [AppNotificationType.adminReply] answers
  /// in: what a tap opens.
  final String? feedbackId;
  final String? title;

  /// The thread and the reply, for [AppNotificationType.forumReply]: what
  /// a tap opens and scrolls to. [postTitle] and [excerpt] are copied at
  /// write time so the row reads without a lookup; [onMyPost] says whether
  /// the reply is to a thread this account opened or one it only joined.
  final String? postId;
  final String? replyId;
  final String? postTitle;
  final String? excerpt;
  final bool onMyPost;

  /// For [AppNotificationType.adminTicket]: a new line in a conversation
  /// already open, rather than a new conversation. The writer's name is in
  /// [title], their words in [message], the conversation in [feedbackId].
  final bool followUp;

  /// What a tap does on an [AppNotificationType.adminMessage]: the
  /// paywall, a screen or a link. Null opens nothing more than the item.
  final NotificationAction? action;

  final bool read;
  final DateTime createdAt;

  const AppNotificationEntity({
    required this.id,
    required this.type,
    required this.fromUid,
    required this.read,
    required this.createdAt,
    this.fromName,
    this.inviteId,
    this.collabId,
    this.recipeTitle,
    this.role,
    this.kind = CollabKind.recipe,
    this.sharedId,
    this.message,
    this.feedbackExcerpt,
    this.feedbackId,
    this.title,
    this.postId,
    this.replyId,
    this.postTitle,
    this.excerpt,
    this.onMyPost = false,
    this.followUp = false,
    this.action,
  });

  AppNotificationEntity withFromName(String name) => AppNotificationEntity(
    id: id,
    type: type,
    fromUid: fromUid,
    fromName: name,
    inviteId: inviteId,
    collabId: collabId,
    recipeTitle: recipeTitle,
    role: role,
    kind: kind,
    sharedId: sharedId,
    message: message,
    feedbackExcerpt: feedbackExcerpt,
    feedbackId: feedbackId,
    title: title,
    postId: postId,
    replyId: replyId,
    postTitle: postTitle,
    excerpt: excerpt,
    onMyPost: onMyPost,
    followUp: followUp,
    action: action,
    read: read,
    createdAt: createdAt,
  );
}
