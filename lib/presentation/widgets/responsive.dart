import 'package:material_ui/material_ui.dart';

/// Брейкпоінти сайту.
extension Responsive on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  bool get isMobile => screenWidth < 720;
  bool get isTablet => screenWidth >= 720 && screenWidth < 1080;
  bool get isDesktop => screenWidth >= 1080;
  double get pagePadding => isMobile ? 20 : 40;
  double get sectionPadding => isMobile ? 64 : 104;
}

/// Обмежує ширину контенту й додає бокові відступи.
class ContentBox extends StatelessWidget {
  const ContentBox({super.key, required this.child, this.maxWidth = 1280});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.pagePadding),
          child: child,
        ),
      ),
    );
  }
}

/// Колонки однакової ширини, вирівняні за верхнім краєм.
class Columns extends StatelessWidget {
  const Columns({super.key, required this.count, required this.children, this.gap = 32});

  final int count;
  final double gap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var row = 0; row < children.length; row += count) ...[
          if (row > 0) SizedBox(height: gap),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = row; i < row + count; i++) ...[
                if (i > row) SizedBox(width: gap),
                Expanded(child: i < children.length ? children[i] : const SizedBox()),
              ],
            ],
          ),
        ],
      ],
    );
  }
}
