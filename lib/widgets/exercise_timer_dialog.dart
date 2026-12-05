import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../models/organ_models.dart';
import '../theme/vita_theme.dart';

class ExerciseTimerDialog extends StatefulWidget {
  const ExerciseTimerDialog({
    super.key,
    required this.exercise,
    required this.organName,
    this.onCompleted,
  });

  final OrganExercise exercise;
  final String organName;
  final VoidCallback? onCompleted;

  static Future<void> show(
    BuildContext context, {
    required OrganExercise exercise,
    required String organName,
    VoidCallback? onCompleted,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => ExerciseTimerDialog(
        exercise: exercise,
        organName: organName,
        onCompleted: onCompleted,
      ),
    );
  }

  @override
  State<ExerciseTimerDialog> createState() => _ExerciseTimerDialogState();
}

class _ExerciseTimerDialogState extends State<ExerciseTimerDialog> {
  late int _remaining;
  Timer? _timer;
  bool _running = false;
  bool _completed = false;
  bool _logged = false;

  @override
  void initState() {
    super.initState();
    _remaining = widget.exercise.durationSeconds;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _triggerComplete() {
    if (!_logged) {
      _logged = true;
      widget.onCompleted?.call();
    }
  }

  void _toggle() {
    if (_completed) {
      _reset();
      _start();
      return;
    }
    if (_running) {
      _pause();
    } else {
      _start();
    }
  }

  void _start() {
    _timer?.cancel();
    setState(() => _running = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_remaining <= 1) {
        t.cancel();
        setState(() {
          _remaining = 0;
          _running = false;
          _completed = true;
        });
        _triggerComplete();
      } else {
        setState(() => _remaining--);
      }
    });
  }

  void _pause() {
    _timer?.cancel();
    setState(() => _running = false);
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _remaining = widget.exercise.durationSeconds;
      _running = false;
      _completed = false;
    });
  }

  String _format(int secs) {
    final m = (secs ~/ 60).toString().padLeft(2, '0');
    final s = (secs % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.exercise.durationSeconds;
    final progress = total > 0 ? (_remaining / total) : 0.0;
    final scheme = Theme.of(context).colorScheme;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      titlePadding: const EdgeInsets.fromLTRB(22, 20, 14, 4),
      contentPadding: const EdgeInsets.fromLTRB(22, 8, 22, 16),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: VitaTheme.exerciseAmber.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.fitness_center_rounded,
              color: VitaTheme.exerciseAmber,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.exercise.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  '${widget.organName} • ${widget.exercise.category}',
                  style: TextStyle(
                    fontSize: 12,
                    color: scheme.onSurface.withValues(alpha: 0.65),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
      content: SizedBox(
        width: 380,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              SizedBox(
                width: 164,
                height: 164,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: _completed ? 1.0 : progress,
                      strokeWidth: 10,
                      strokeCap: StrokeCap.round,
                      backgroundColor:
                          VitaTheme.exerciseAmber.withValues(alpha: 0.14),
                      color: _completed
                          ? VitaTheme.fruitGreen
                          : VitaTheme.exerciseAmber,
                    ),
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_completed)
                            const Icon(
                              Icons.check_circle_rounded,
                              color: VitaTheme.fruitGreen,
                              size: 34,
                            ),
                          Text(
                            _completed ? 'Done!' : _format(_remaining),
                            style: TextStyle(
                              fontSize: _completed ? 24 : 33,
                              fontWeight: FontWeight.w800,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                              color: _completed
                                  ? VitaTheme.fruitGreen
                                  : scheme.onSurface,
                            ),
                          ),
                          Text(
                            _completed
                                ? (_logged ? 'Logged to My Health' : 'Great session')
                                : (_running ? 'In progress' : 'Ready'),
                            style: TextStyle(
                              fontSize: 11.5,
                              color: scheme.onSurface.withValues(alpha: 0.62),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: _reset,
                    icon: const Icon(Icons.replay_rounded, size: 18),
                    label: const Text('Reset'),
                  ),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: _completed
                          ? VitaTheme.fruitGreen
                          : VitaTheme.exerciseAmber,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                    onPressed: _toggle,
                    icon: Icon(
                      _completed
                          ? Icons.replay_rounded
                          : (_running
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded),
                    ),
                    label: Text(
                      _completed
                          ? 'Repeat'
                          : (_running ? 'Pause' : 'Start Timer'),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              if (widget.onCompleted != null && !_logged) ...[
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: () {
                    _timer?.cancel();
                    setState(() {
                      _running = false;
                      _completed = true;
                      _remaining = 0;
                    });
                    _triggerComplete();
                  },
                  icon: const Icon(Icons.check_circle_outline_rounded, size: 18),
                  label: const Text('Mark Done & Save to Health Log'),
                ),
              ],
              const SizedBox(height: 14),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Guided Steps',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: scheme.onSurface,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              ...widget.exercise.steps.asMap().entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 7),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: VitaTheme.exerciseAmber.withValues(alpha: 0.16),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${entry.key + 1}',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: VitaTheme.exerciseAmber,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          entry.value,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.35,
                            color: scheme.onSurface.withValues(alpha: 0.86),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
