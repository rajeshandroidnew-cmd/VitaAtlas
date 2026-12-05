import 'package:material_ui/material_ui.dart';
import '../models/organ_models.dart';
import '../theme/vita_theme.dart';

class MaleFemaleToggle extends StatelessWidget {
  const MaleFemaleToggle({
    super.key,
    required this.activeSex,
    required this.onChanged,
    this.compact = false,
  });

  final BiologicalSex activeSex;
  final ValueChanged<BiologicalSex> onChanged;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark
        ? const Color(0xFF16252F)
        : Colors.teal.withValues(alpha: 0.09);

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.10)
              : Colors.teal.withValues(alpha: 0.18),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SexSegment(
            sex: BiologicalSex.male,
            selected: activeSex == BiologicalSex.male,
            compact: compact,
            onTap: () => onChanged(BiologicalSex.male),
          ),
          const SizedBox(width: 2),
          _SexSegment(
            sex: BiologicalSex.female,
            selected: activeSex == BiologicalSex.female,
            compact: compact,
            onTap: () => onChanged(BiologicalSex.female),
          ),
        ],
      ),
    );
  }
}

class _SexSegment extends StatelessWidget {
  const _SexSegment({
    required this.sex,
    required this.selected,
    required this.compact,
    required this.onTap,
  });

  final BiologicalSex sex;
  final bool selected;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = VitaTheme.sexColor(sex, dark: isDark);

    return Semantics(
      button: true,
      selected: selected,
      label: '${sex.label} anatomy mode (35 organs)',
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 10 : 14,
            vertical: compact ? 6 : 7,
          ),
          decoration: BoxDecoration(
            color: selected ? accent : Colors.transparent,
            borderRadius: BorderRadius.circular(26),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.30),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                sex.icon,
                size: compact ? 15 : 17,
                color: selected
                    ? Colors.white
                    : Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.72),
              ),
              const SizedBox(width: 4),
              Text(
                sex.label,
                style: TextStyle(
                  fontSize: compact ? 12 : 13,
                  fontWeight: FontWeight.w700,
                  color: selected
                      ? Colors.white
                      : Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.78),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
