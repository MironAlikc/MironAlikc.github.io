import 'package:material_ui/material_ui.dart';

/// Брейкпоінти сайту.
extension Responsive on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  bool get isMobile => screenWidth < 700;
  bool get isTablet => screenWidth >= 700 && screenWidth < 1080;
  double get pagePadding => isMobile ? 20 : 40;
}

/// Обмежує ширину контенту й додає бокові відступи.
class ContentBox extends StatelessWidget {
  const ContentBox({super.key, required this.child, this.maxWidth = 1160});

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
