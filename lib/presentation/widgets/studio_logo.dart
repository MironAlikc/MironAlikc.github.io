import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';

/// Логотип: літера M із пікселів, один піксель світиться, + назва.
class StudioLogo extends StatelessWidget {
  const StudioLogo({super.key, this.showName = true});

  final bool showName;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'MirPixel',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CustomPaint(size: Size.square(40), painter: _MarkPainter()),
          if (showName) ...[
            const SizedBox(width: 12),
            Text('MirPixel', style: AppTheme.heading(size: 18)),
          ],
        ],
      ),
    );
  }
}

/// Той самий знак, що й у `web/favicon.svg`: сітка 8×8, літера 5×5.
class _MarkPainter extends CustomPainter {
  const _MarkPainter();

  static const _rows = ['X...o', 'XX.XX', 'X.X.X', 'X...X', 'X...X'];

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / 8;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(size.width * 0.28)),
      Paint()..color = AppColors.tiffany,
    );
    // Один контур на всі темні пікселі, щоб між ними не було щілин.
    final letter = Path();
    for (final (y, row) in _rows.indexed) {
      for (var x = 0; x < row.length; x++) {
        final rect = Rect.fromLTWH((x + 1.5) * cell, (y + 1.5) * cell, cell, cell);
        if (row[x] == 'X') letter.addRect(rect);
        if (row[x] == 'o') canvas.drawRect(rect, Paint()..color = Colors.white);
      }
    }
    canvas.drawPath(letter, Paint()..color = AppColors.onTiffany);
  }

  @override
  bool shouldRepaint(_MarkPainter oldDelegate) => false;
}
