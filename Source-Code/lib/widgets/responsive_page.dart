import 'package:material_ui/material_ui.dart';

import '../utils/responsive.dart';

/// A scrollable page wrapper that applies responsive horizontal padding and
/// constrains content width on larger screens.
class ResponsivePage extends StatelessWidget {
  final Widget child;
  final bool scrollable;
  final EdgeInsetsGeometry? padding;

  const ResponsivePage({
    super.key,
    required this.child,
    this.scrollable = true,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final horizontal = Responsive.horizontalPadding(context);
    final content = Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: Responsive.maxContentWidth(context),
        ),
        child: Padding(
          padding: padding ??
              EdgeInsets.symmetric(horizontal: horizontal, vertical: 20),
          child: child,
        ),
      ),
    );

    if (!scrollable) return content;
    return SingleChildScrollView(child: content);
  }
}

