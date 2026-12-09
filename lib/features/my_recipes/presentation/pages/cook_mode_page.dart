import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_motion.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/services/cook_session_service.dart';
import '../../../../core/utils/i18n/strings.g.dart';
import '../../../../core/utils/step_duration.dart';
import '../../../../core/widgets/clay/clay.dart';
import '../../../../core/widgets/measurement_unit_label.dart';
import '../../../../core/widgets/press_scale.dart';
import '../../domain/entities/recipe_entity.dart';
import '../../domain/entities/recipe_ingredient_entity.dart';
import '../../domain/step_ingredients.dart';
import '../widgets/ingredient_section_heading.dart';
import '../../domain/cook_voice_command.dart';
import '../cook_voice_listener.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../../../core/features/feature_gate.dart';

/// One step at a time, in type large enough to read from across the counter,
/// with the screen kept awake. Each step shows the ingredients it mentions
/// and, when the text names a duration, a timer for it. The step and the
/// timers live in [CookSessionService], so closing this screen pauses
/// nothing: the inbox keeps a way back in, and only "done" ends the cooking.
class CookModePage extends StatefulWidget {
  final RecipeEntity recipe;

  const CookModePage({super.key, required this.recipe});

  @override
  State<CookModePage> createState() => _CookModePageState();
}

class _CookModePageState extends State<CookModePage> {
  final _session = CookSessionService();
  late final PageController _pages;

  List<String> get _steps => widget.recipe.steps;
  String get _id => widget.recipe.id;
  CookSession? get _cook => _session.session(_id);
  int get _index => _cook?.stepIndex ?? 0;

  @override
  void initState() {
    super.initState();
    final cook = _session.start(widget.recipe);
    _session.screenShown(_id);
    _pages = PageController(initialPage: cook.stepIndex);
    _readIndex = cook.stepIndex;
    _session.addListener(_followSession);
    // No wakelock on the web and in tests; cooking carries on without it.
    unawaited(WakelockPlus.enable().catchError((_) {}));
    // Made only when the console allows it; it resumes listening by itself
    // when the cook left it on last time.
    if (FeaturesFlags.cookVoiceNext.isEnabled) {
      final voice = _voice = CookVoiceListener(onCommand: _onVoiceCommand);
      voice.problem.addListener(_onVoiceProblem);
      unawaited(voice.init());
    }
  }

  /// Spoken "next / back / again / timer" (see CookVoiceListener). Null
  /// while the feature is off.
  CookVoiceListener? _voice;

  /// The step last read aloud, or the one the screen opened on: a settle
  /// on another step reads that one while the microphone is on.
  int _readIndex = 0;

  /// With the microphone on, the cook is not looking: whatever moved the
  /// page (a spoken "next", a button, a swipe, Shefi), the new step is read
  /// aloud once it settles. Called after every scroll end of the pager.
  void _readIfMoved() {
    final voice = _voice;
    if (!mounted || voice == null || _steps.isEmpty || !_pages.hasClients) {
      return;
    }
    final index = _pages.page?.round();
    if (index == null || index == _readIndex) return;
    _readIndex = index;
    if (!voice.enabled.value || !FeaturesFlags.cookVoiceReadStep.isEnabled) {
      return;
    }
    unawaited(voice.speak(_steps[index.clamp(0, _steps.length - 1)]));
  }

  void _onVoiceCommand(CookVoiceCommand command) {
    if (!mounted || _steps.isEmpty) return;
    HapticFeedback.selectionClick();
    switch (command) {
      case CookVoiceCommand.next:
        // On the last step "next" stays put: finishing ends the session,
        // which a half-heard word should not do.
        _go(_index + 1);
      case CookVoiceCommand.previous:
        _go(_index - 1);
      case CookVoiceCommand.repeat:
        _readIndex = _index;
        unawaited(_voice?.speak(_steps[_index]));
      case CookVoiceCommand.timer:
        final timer = _cook?.timers[_index];
        if (FeaturesFlags.cookTimers.isEnabled &&
            timer != null &&
            !timer.running) {
          _session.toggleTimer(_id, _index);
        }
    }
  }

  void _onVoiceProblem() {
    if (!mounted || _voice?.problem.value == null) return;
    AppDialog.warning(message: t.cookMode.voiceMicDenied).notify(context);
  }

  Future<void> _toggleVoice() async {
    final voice = _voice;
    if (voice == null) return;
    if (!guardFeature(context, FeaturesFlags.cookVoiceNext)) return;
    await voice.setEnabled(!voice.enabled.value);
  }

  @override
  void dispose() {
    _session.removeListener(_followSession);
    _voice?.problem.removeListener(_onVoiceProblem);
    unawaited(_voice?.dispose());
    _session.screenHidden(_id);
    unawaited(WakelockPlus.disable().catchError((_) {}));
    _pages.dispose();
    super.dispose();
  }

  /// Shefi, a notification action or the inbox may move the session's step
  /// while this screen is open: the card follows it. A swipe or an animation
  /// in flight is left alone (its own page change will set the step); once
  /// it settles, [_onScrollEnd] catches up with anything that moved meanwhile.
  void _followSession() {
    final cook = _cook;
    if (!mounted || cook == null || _steps.isEmpty || !_pages.hasClients) {
      return;
    }
    final position = _pages.position;
    if (position.isScrollingNotifier.value) return;
    final target = cook.stepIndex.clamp(0, _steps.length - 1);
    final current = _pages.page?.round();
    if (current == null || current == target) return;
    _go(target);
  }

  bool _onScrollEnd(ScrollEndNotification notification) {
    // Depth 0 is the pager itself; a step's own list scrolling ends deeper.
    final pager = notification.depth == 0;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _followSession();
      if (pager) _readIfMoved();
    });
    return false;
  }

  void _go(int index) {
    if (index < 0 || index >= _steps.length) return;
    _pages.animateToPage(
      index,
      duration: AppMotion.emphasized,
      curve: AppMotion.easeOut,
    );
  }

  Future<void> _finish() async {
    await showDialog<void>(
      context: context,
      builder: (context) =>
          _FinishedDialog(onClose: () => Navigator.of(context).pop()),
    );
    _session.finish(_id);
    if (mounted) Navigator.of(context).maybePop();
  }

  void _showIngredients() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) =>
          _IngredientsSheet(ingredients: widget.recipe.ingredients),
    );
  }

  /// The ingredients whose name appears in the step text, so the amount is
  /// right under the instruction that uses it.
  List<RecipeIngredientEntity> _ingredientsIn(String step) =>
      ingredientsInStep(step, widget.recipe.ingredients);

  @override
  Widget build(BuildContext context) {
    final total = _steps.length;

    return ClayScaffold(
      appBar: ClayTopAppBar(
        title: t.cookMode.title,
        leadingIcon: Icons.close_rounded,
        onLeadingTap: () => Navigator.of(context).maybePop(),
        actions: [
          if (widget.recipe.ingredients.isNotEmpty)
            ClayIconButton(
              icon: Icons.format_list_bulleted_rounded,
              tooltip: t.cookMode.ingredients,
              onTap: _showIngredients,
            ),
          const SizedBox(width: AppSpacing.base),
          // Always in reach: the only way the cooking ends.
          _FinishPill(onTap: total == 0 ? null : _finish),
        ],
      ),
      body: total == 0
          ? ClayEmptyState(
              icon: Icons.restaurant_rounded,
              message: t.cookMode.noSteps,
            )
          : AnimatedBuilder(
              animation: _session,
              builder: (context, _) {
                // Finished elsewhere (the inbox's "end"): nothing to show.
                final cook = _cook;
                if (cook == null) return const SizedBox.shrink();
                final isLast = _index == total - 1;
                return SafeArea(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.marginMobile,
                          AppSpacing.gutter,
                          AppSpacing.marginMobile,
                          0,
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  t.cookMode.stepOf(
                                    n: '${_index + 1}',
                                    total: '$total',
                                  ),
                                  style: AppTextStyles.labelMd.copyWith(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                // The screen-on note gives way to the step
                                // count: on a narrow phone, a larger text
                                // size or a longer language it ellipsizes
                                // instead of overflowing the row.
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Icon(
                                        Icons.brightness_7_rounded,
                                        size: 14,
                                        color: AppColors.outline,
                                      ),
                                      const SizedBox(width: AppSpacing.xs),
                                      Flexible(
                                        child: Text(
                                          t.cookMode.screenOn,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppTextStyles.labelSm.copyWith(
                                            color: AppColors.outline,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // The microphone switch for spoken
                                // commands sits with the step it moves
                                // (the bar is full: close, title,
                                // ingredients, done).
                                if (_voice case final voice?) ...[
                                  const SizedBox(width: AppSpacing.sm),
                                  ValueListenableBuilder<bool>(
                                    valueListenable: voice.enabled,
                                    builder: (context, on, _) => ClayIconButton(
                                      icon: on
                                          ? Icons.mic_rounded
                                          : Icons.mic_off_rounded,
                                      size: 32,
                                      filled: on,
                                      tooltip: on
                                          ? t.cookMode.voiceOff
                                          : t.cookMode.voiceOn,
                                      onTap: _toggleVoice,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: AppSpacing.base),
                            ClayProgressBar(
                              value: (_index + 1) / total,
                              height: AppSpacing.sm,
                            ),
                            if (_voice case final voice?)
                              _VoiceIndicator(voice: voice),
                          ],
                        ),
                      ),
                      // Every timer counting down, whichever step it is on.
                      _RunningTimersStrip(
                        timers: FeaturesFlags.cookTimers.isEnabled
                            ? cook.activeTimers
                            : const [],
                        onTap: _go,
                      ),
                      Expanded(
                        child: NotificationListener<ScrollEndNotification>(
                          onNotification: _onScrollEnd,
                          child: PageView.builder(
                            controller: _pages,
                            itemCount: total,
                            onPageChanged: (i) {
                              HapticFeedback.selectionClick();
                              _session.setStep(_id, i);
                            },
                            itemBuilder: (context, i) => _StepPage(
                              number: i + 1,
                              text: _steps[i],
                              ingredients: _ingredientsIn(_steps[i]),
                              timer: cook.timers[i],
                              onToggleTimer: () => _session.toggleTimer(_id, i),
                              onResetTimer: () => _session.resetTimer(_id, i),
                              onChooseLength: (seconds) =>
                                  _session.chooseTimerLength(_id, i, seconds),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.marginMobile,
                          AppSpacing.sm,
                          AppSpacing.marginMobile,
                          AppSpacing.gutter,
                        ),
                        child: Row(
                          children: [
                            ClayIconButton(
                              icon: Icons.arrow_back_rounded,
                              size: 56,
                              tooltip: t.cookMode.previous,
                              onTap: _index == 0 ? null : () => _go(_index - 1),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: ClayButton(
                                label: isLast
                                    ? t.cookMode.finish
                                    : t.cookMode.next,
                                icon: isLast
                                    ? Icons.check_rounded
                                    : Icons.arrow_forward_rounded,
                                expanded: true,
                                onPressed: isLast
                                    ? _finish
                                    : () => _go(_index + 1),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

/// While voice commands are on: a mic dot that is lit while the microphone
/// is open, and the last command understood (or what can be said).
class _VoiceIndicator extends StatelessWidget {
  final CookVoiceListener voice;

  const _VoiceIndicator({required this.voice});

  static String _name(CookVoiceCommand command) => switch (command) {
    CookVoiceCommand.next => t.cookMode.next,
    CookVoiceCommand.previous => t.cookMode.previous,
    CookVoiceCommand.repeat => t.cookMode.repeat,
    CookVoiceCommand.timer => t.cookMode.startTimer,
  };

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        voice.enabled,
        voice.listening,
        voice.lastHeard,
      ]),
      builder: (context, _) {
        if (!voice.enabled.value) return const SizedBox.shrink();
        final open = voice.listening.value;
        final heard = voice.lastHeard.value;
        return Padding(
          padding: const EdgeInsets.only(top: AppSpacing.sm),
          // Announced when it changes, so a screen-reader user hears what
          // the app understood.
          child: Semantics(
            liveRegion: true,
            child: Row(
              children: [
                AnimatedContainer(
                  duration: AppMotion.fade(context, AppMotion.quick),
                  curve: AppMotion.easeOut,
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: open ? AppColors.error : AppColors.outlineVariant,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Icon(Icons.mic_rounded, size: 14, color: AppColors.primary),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    heard == null
                        ? t.cookMode.voiceListening
                        : t.cookMode.voiceHeard(command: _name(heard)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.labelSm.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// "Done" in the app bar: a small stadium that reads as a button, not an icon.
class _FinishPill extends StatelessWidget {
  final VoidCallback? onTap;

  const _FinishPill({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final ink = enabled ? AppColors.onSecondaryContainer : AppColors.outline;
    return PressScale(
      onTap: onTap,
      child: Container(
        // Capped: the pill shares the top bar with the close and the
        // ingredients buttons, and at a large text size "Done cooking"
        // alone outgrew what they leave. It ellipsizes instead.
        constraints: const BoxConstraints(maxWidth: 180),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.base,
        ),
        decoration: ShapeDecoration(
          color: enabled
              ? AppColors.secondaryContainer
              : AppColors.surfaceContainer,
          shape: const StadiumBorder(),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_rounded, size: 18, color: ink),
            const SizedBox(width: AppSpacing.xs),
            Flexible(
              child: Text(
                t.cookMode.finish,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.labelMd.copyWith(color: ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// All timers counting down (or just finished), one row each, pinned above
/// the step so none is out of sight. A row jumps to its step.
class _RunningTimersStrip extends StatelessWidget {
  final List<MapEntry<int, CookTimer>> timers;
  final ValueChanged<int> onTap;

  const _RunningTimersStrip({required this.timers, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: AppMotion.standard,
      curve: AppMotion.easeOut,
      alignment: Alignment.topCenter,
      child: timers.isEmpty
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.marginMobile,
                AppSpacing.sm,
                AppSpacing.marginMobile,
                0,
              ),
              child: ClayCard(
                radius: AppRadius.md,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gutter,
                  vertical: AppSpacing.sm,
                ),
                child: Column(
                  children: [
                    for (final entry in timers)
                      CookTimerRow(
                        step: entry.key + 1,
                        timer: entry.value,
                        onTap: () => onTap(entry.key),
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}

/// A compact timer line: step, remaining over total, and a bar. Shared with
/// the inbox card, which shows the same timers outside cook mode.
class CookTimerRow extends StatelessWidget {
  final int step;
  final CookTimer timer;
  final VoidCallback? onTap;

  const CookTimerRow({
    super.key,
    required this.step,
    required this.timer,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final finished = timer.finished;
    final ink = finished ? AppColors.secondary : AppColors.primary;
    final label = t.cookMode.stepLabel(n: '$step');
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.base),
        child: Column(
          children: [
            Row(
              children: [
                Icon(
                  finished
                      ? Icons.notifications_active_rounded
                      : Icons.timer_rounded,
                  size: 18,
                  color: ink,
                ),
                const SizedBox(width: AppSpacing.base),
                Expanded(
                  child: Text(
                    finished ? '$label · ${t.cookMode.timeUp}' : label,
                    style: AppTextStyles.labelMd.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  timer.display,
                  style: AppTextStyles.bodyLg.copyWith(
                    color: ink,
                    fontWeight: FontWeight.w700,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.base),
            ClayProgressBar(value: timer.progress, height: AppSpacing.base),
          ],
        ),
      ),
    );
  }
}

class _StepPage extends StatelessWidget {
  final int number;
  final String text;
  final List<RecipeIngredientEntity> ingredients;
  final CookTimer? timer;
  final VoidCallback onToggleTimer;
  final VoidCallback onResetTimer;
  final ValueChanged<int> onChooseLength;

  const _StepPage({
    required this.number,
    required this.text,
    required this.ingredients,
    required this.timer,
    required this.onToggleTimer,
    required this.onResetTimer,
    required this.onChooseLength,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.marginMobile,
        AppSpacing.gutter,
        AppSpacing.marginMobile,
        AppSpacing.gutter,
      ),
      children: [
        // The timer and its controls lead, so starting it never means
        // scrolling past the instruction first.
        if (timer != null)
          FeatureGate(
            feature: FeaturesFlags.cookTimers,
            gapAfter: AppSpacing.sm,
            child: _TimerCard(
              timer: timer!,
              onToggle: onToggleTimer,
              onReset: onResetTimer,
              onChooseLength: onChooseLength,
            ),
          ),
        ClayCard(
          radius: AppRadius.lg,
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primaryFixed,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$number',
                  style: AppTextStyles.headlineMd.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.gutter),
              // Large enough to read with the phone propped behind the hob.
              Text(
                text,
                style: AppTextStyles.headlineMd.copyWith(
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        if (ingredients.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          ClayCard(
            radius: AppRadius.md,
            padding: const EdgeInsets.all(AppSpacing.gutter),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.cookMode.inThisStep,
                  style: AppTextStyles.labelMd.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.base),
                Wrap(
                  spacing: AppSpacing.base,
                  runSpacing: AppSpacing.base,
                  children: [
                    for (final ingredient in ingredients)
                      _AmountChip(ingredient: ingredient),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _AmountChip extends StatelessWidget {
  final RecipeIngredientEntity ingredient;

  const _AmountChip({required this.ingredient});

  @override
  Widget build(BuildContext context) {
    final amount = ingredient.isAmountMissing
        ? kMissingInfoPlaceholder
        : ingredient.displayAmount;
    final unit = measurementUnitLabel(ingredient.unit);
    final quantity = [amount, unit].where((s) => s.isNotEmpty).join(' ');
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.base,
      ),
      decoration: ShapeDecoration(
        color: AppColors.surfaceContainerLow,
        shape: StadiumBorder(side: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            quantity,
            style: AppTextStyles.bodyLg.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: AppSpacing.base),
          // Flexible: a long, model-written ingredient line wraps inside
          // the chip instead of overflowing the step card.
          Flexible(child: Text(ingredient.name, style: AppTextStyles.bodyMd)),
        ],
      ),
    );
  }
}

class _TimerCard extends StatelessWidget {
  final CookTimer timer;
  final VoidCallback onToggle;
  final VoidCallback onReset;
  final ValueChanged<int> onChooseLength;

  const _TimerCard({
    required this.timer,
    required this.onToggle,
    required this.onReset,
    required this.onChooseLength,
  });

  @override
  Widget build(BuildContext context) {
    final finished = timer.finished;
    return ClayCard(
      radius: AppRadius.md,
      padding: const EdgeInsets.all(AppSpacing.gutter),
      color: finished ? AppColors.secondaryContainer : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                finished
                    ? Icons.notifications_active_rounded
                    : Icons.timer_rounded,
                size: 20,
                color: finished
                    ? AppColors.onSecondaryContainer
                    : AppColors.primary,
              ),
              const SizedBox(width: AppSpacing.base),
              // At a large text size the 40 pt clock alone nears the card's
              // width: the label ellipsizes and the clock scales down
              // rather than the row overflowing.
              Expanded(
                child: Text(
                  finished ? t.cookMode.timeUp : t.cookMode.timer,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelMd.copyWith(
                    color: finished
                        ? AppColors.onSecondaryContainer
                        : AppColors.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.base),
              Flexible(
                flex: 2,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    formatClock(timer.remaining),
                    style: AppTextStyles.displayLg.copyWith(
                      color: finished
                          ? AppColors.onSecondaryContainer
                          : AppColors.onSurface,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClayProgressBar(value: timer.progress, height: AppSpacing.base),
          // "10–13 minutes": the length is the cook's to pick, until the
          // timer starts. Hidden once it runs; a reset brings it back.
          if (timer.hasRange &&
              timer.idle &&
              FeaturesFlags.cookTimerRange.isEnabled) ...[
            const SizedBox(height: AppSpacing.gutter),
            Row(
              children: [
                Expanded(
                  child: Text(
                    t.cookMode.chooseLength,
                    style: AppTextStyles.labelMd.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                _LengthDropdown(
                  options: timerLengthOptions(timer.rangeMin, timer.rangeMax),
                  selected: timer.total,
                  onChanged: onChooseLength,
                ),
              ],
            ),
          ],
          const SizedBox(height: AppSpacing.gutter),
          Row(
            children: [
              Expanded(
                child: ClayButton(
                  label: finished
                      ? t.cookMode.reset
                      : timer.running
                      ? t.cookMode.pause
                      : timer.remaining == timer.total
                      ? t.cookMode.startTimer
                      : t.cookMode.resume,
                  icon: finished
                      ? Icons.replay_rounded
                      : timer.running
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded,
                  expanded: true,
                  onPressed: onToggle,
                ),
              ),
              if (!finished && timer.remaining != timer.total) ...[
                const SizedBox(width: AppSpacing.sm),
                ClayIconButton(
                  icon: Icons.replay_rounded,
                  size: 56,
                  tooltip: t.cookMode.reset,
                  onTap: onReset,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

String _lengthLabel(int seconds) => seconds % 60 == 0
    ? t.cookMode.minutesShort(n: seconds ~/ 60)
    : formatClock(seconds);

/// The timer's length within a step's range: one field showing the pick,
/// with an arrow; a tap drops down every length the step allows.
class _LengthDropdown extends StatelessWidget {
  final List<int> options;
  final int selected;
  final ValueChanged<int> onChanged;

  const _LengthDropdown({
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      initialValue: selected,
      tooltip: t.cookMode.chooseLength,
      onSelected: onChanged,
      position: PopupMenuPosition.under,
      color: AppColors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      // A long range ("1–2 hours") scrolls inside the menu.
      constraints: const BoxConstraints(minWidth: 140, maxHeight: 360),
      itemBuilder: (context) => [
        for (final seconds in options)
          PopupMenuItem<int>(
            value: seconds,
            height: 48,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _lengthLabel(seconds),
                    style: AppTextStyles.bodyLg.copyWith(
                      color: seconds == selected
                          ? AppColors.primary
                          : AppColors.onSurface,
                      fontWeight: seconds == selected
                          ? FontWeight.w700
                          : FontWeight.w500,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                if (seconds == selected)
                  Icon(Icons.check_rounded, size: 20, color: AppColors.primary),
              ],
            ),
          ),
      ],
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsetsDirectional.only(
          start: AppSpacing.md,
          end: AppSpacing.sm,
        ),
        decoration: ShapeDecoration(
          color: AppColors.surfaceContainerLow,
          shape: StadiumBorder(
            side: BorderSide(color: AppColors.outlineVariant),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _lengthLabel(selected),
              style: AppTextStyles.bodyLg.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}

class _IngredientsSheet extends StatefulWidget {
  final List<RecipeIngredientEntity> ingredients;

  const _IngredientsSheet({required this.ingredients});

  @override
  State<_IngredientsSheet> createState() => _IngredientsSheetState();
}

class _IngredientsSheetState extends State<_IngredientsSheet> {
  final Set<int> _done = {};

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.35,
      maxChildSize: 0.92,
      expand: false,
      builder: (context, controller) => DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.lg),
          ),
        ),
        child: ListView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.marginMobile,
            AppSpacing.sm,
            AppSpacing.marginMobile,
            AppSpacing.xl,
          ),
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.gutter),
            ClaySectionHeader(title: t.cookMode.ingredients, underline: true),
            const SizedBox(height: AppSpacing.sm),
            for (final entry in widget.ingredients.asMap().entries) ...[
              ?IngredientSectionHeading.at(widget.ingredients, entry.key),
              _IngredientRow(
                ingredient: entry.value,
                done: _done.contains(entry.key),
                onTap: () => setState(() {
                  if (!_done.add(entry.key)) _done.remove(entry.key);
                }),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _IngredientRow extends StatelessWidget {
  final RecipeIngredientEntity ingredient;
  final bool done;
  final VoidCallback onTap;

  const _IngredientRow({
    required this.ingredient,
    required this.done,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final amount = ingredient.isAmountMissing
        ? kMissingInfoPlaceholder
        : ingredient.displayAmount;
    final unit = measurementUnitLabel(ingredient.unit);
    final line = [
      amount,
      unit,
      ingredient.name,
    ].where((s) => s.isNotEmpty).join(' ');
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.base),
        child: Row(
          children: [
            BouncyCheckbox(
              value: done,
              onChanged: (_) => onTap(),
              semanticLabel: line,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: AnimatedDefaultTextStyle(
                duration: AppMotion.quick,
                style: AppTextStyles.bodyLg.copyWith(
                  color: done ? AppColors.outline : AppColors.onSurface,
                  decoration: done ? TextDecoration.lineThrough : null,
                ),
                child: Text(line),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FinishedDialog extends StatelessWidget {
  final VoidCallback onClose;

  const _FinishedDialog({required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(AppSpacing.md),
      child: ClayCard(
        radius: AppRadius.lg,
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.secondaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.restaurant_rounded,
                size: 36,
                color: AppColors.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: AppSpacing.gutter),
            Text(
              t.cookMode.finishedTitle,
              style: AppTextStyles.headlineMd,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.base),
            Text(
              t.cookMode.finishedBody,
              style: AppTextStyles.bodyMd.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.md),
            ClayButton(
              label: t.common.done,
              icon: Icons.check_rounded,
              expanded: true,
              onPressed: onClose,
            ),
          ],
        ),
      ),
    );
  }
}
