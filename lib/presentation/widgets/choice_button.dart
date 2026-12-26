import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

/// Кнопка-перемикач: вибрана залита кольором.
class ChoiceButton extends StatelessWidget {
  const ChoiceButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final ink = selected ? AppColors.onTiffany : AppColors.text;
    // Назва й стан в одному вузлі: скрінрідер читає їх разом.
    return MergeSemantics(
      child: Semantics(
        toggled: selected,
        child: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: selected ? AppColors.tiffany : AppColors.panel,
            foregroundColor: ink,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          ),
          onPressed: onTap,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 20, color: ink), const SizedBox(width: 10)],
              Flexible(child: Text(label)),
            ],
          ),
        ),
      ),
    );
  }
}
