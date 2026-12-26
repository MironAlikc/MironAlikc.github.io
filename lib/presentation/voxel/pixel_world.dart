import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_lang.dart';
import '../../core/l10n/extra_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import 'voxel_shapes.dart';
import 'voxel_stage.dart';

/// Світ із пікселів: планета, логотип і телефон з одних і тих самих кубиків.
class PixelWorld extends StatefulWidget {
  const PixelWorld({super.key, required this.maxSize});

  /// Найбільша сторона сцени.
  final double maxSize;

  @override
  State<PixelWorld> createState() => _PixelWorldState();
}

class _PixelWorldState extends State<PixelWorld> {
  VoxelShape _shape = VoxelShape.planet;

  void _show(VoxelShape shape) => setState(() => _shape = shape);

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return Column(
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: widget.maxSize),
          child: AspectRatio(
            aspectRatio: 1,
            child: Semantics(
              image: true,
              label: X.worldLabel.of(lang),
              child: VoxelStage(
                shape: _shape,
                onTap: () => _show(VoxelShape.values[(_shape.index + 1) % 3]),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (i, shape) in VoxelShape.values.indexed)
              Semantics(
                toggled: shape == _shape,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: shape == _shape ? AppColors.tiffany : AppColors.panel,
                    foregroundColor: shape == _shape ? AppColors.onTiffany : AppColors.text,
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                  ),
                  onPressed: () => _show(shape),
                  child: Text(X.worldShapes[i].of(lang)),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text(X.worldHint.of(lang), textAlign: TextAlign.center, style: AppTheme.body(size: 16)),
      ],
    );
  }
}
