import 'package:material_ui/material_ui.dart';

/// Блок, що розкривається по кліку на заголовок.
class ExpandTile extends StatefulWidget {
  const ExpandTile({
    super.key,
    required this.header,
    required this.child,
    required this.ink,
    this.padding = EdgeInsets.zero,
  });

  final Widget header;
  final Widget child;
  final Color ink;
  final EdgeInsets padding;

  @override
  State<ExpandTile> createState() => _ExpandTileState();
}

class _ExpandTileState extends State<ExpandTile> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 260);
    return Material(
      type: MaterialType.transparency,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: _open,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              hoverColor: widget.ink.withValues(alpha: 0.05),
              focusColor: widget.ink.withValues(alpha: 0.14),
              onTap: () => setState(() => _open = !_open),
              child: Padding(
                padding: widget.padding,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: widget.header),
                    const SizedBox(width: 16),
                    AnimatedRotation(
                      turns: _open ? 0.125 : 0,
                      duration: duration,
                      child: Icon(Icons.add_rounded, size: 28, color: widget.ink),
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: duration,
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: _open ? widget.child : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}
