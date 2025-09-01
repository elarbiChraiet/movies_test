import '../screens/exports.dart';

//! Extensions on Widget
extension WidgetModifier on Widget {
  RepaintBoundary repaintBoundary({Key? key}) => RepaintBoundary(key: key, child: this);

  TextButton onPressed(VoidCallback? action, {Key? key}) =>
      TextButton(key: key, onPressed: action, child: this);

  Card withCard() => Card(key: key, child: this);

  Positioned positioned({
    double? left,
    double? right,
    double? top,
    double? bottom,
    double? width,
    double? height,
  }) => Positioned(
    left: left,
    right: right,
    top: top,
    bottom: bottom,
    width: width,
    height: height,
    child: this,
  );

  SafeArea safeArea({
    final bool safeAreaTop = true,
    final bool safeAreaBottom = true,
    final bool safeAreaRight = true,
    final bool safeAreaLeft = true,
    EdgeInsets minimum = EdgeInsets.zero,
    bool maintainBottomViewPadding = false,
  }) => SafeArea(
    top: safeAreaTop,
    bottom: safeAreaBottom,
    right: safeAreaRight,
    left: safeAreaLeft,
    minimum: minimum,
    maintainBottomViewPadding: maintainBottomViewPadding,
    child: this,
  );

  IconButton asIconButton({required VoidCallback onTap}) =>
      IconButton(onPressed: onTap, icon: this);

  Padding overallPadding([double value = 16]) =>
      Padding(key: key, padding: EdgeInsets.all(value.sp), child: this);

  Padding symmetricPadding({double horizontal = 0, double vertical = 0}) => Padding(
    key: key,
    padding: EdgeInsets.symmetric(horizontal: horizontal.w, vertical: vertical.h),
    child: this,
  );

  Padding customPadding({double left = 0, double right = 0, double top = 0, double bottom = 0}) =>
      Padding(
        key: key,
        padding: EdgeInsets.fromLTRB(left.w, top.h, right.w, bottom.h),
        child: this,
      );

  ClipRRect clipRRect({
    Key? key,
    BorderRadiusGeometry? borderRadius,
    CustomClipper<RRect>? clipper,
    Clip clipBehavior = Clip.antiAlias,
  }) => ClipRRect(
    key: key,
    borderRadius: borderRadius ?? BorderRadius.circular(5.r),
    clipper: clipper,
    clipBehavior: clipBehavior,
    child: this,
  );

  Widget center({Key? key, bool enabled = true, double? widthFactor, double? heightFactor}) =>
      enabled
      ? Center(key: key, widthFactor: widthFactor, heightFactor: heightFactor, child: this)
      : this;

  ColoredBox coloredBox({Key? key, required Color color, bool top = true}) =>
      ColoredBox(key: key, color: color, child: this);

  Visibility visibleWhen(
    bool visible, {
    Key? key,
    Widget replacement = const SizedBox.shrink(),
    bool maintainState = false,
    bool maintainAnimation = false,
    bool maintainSize = false,
    bool maintainSemantics = false,
    bool maintainInteractivity = false,
  }) => Visibility(
    key: key,
    replacement: replacement,
    visible: visible,
    maintainState: maintainState,
    maintainAnimation: maintainAnimation,
    maintainSize: maintainSize,
    maintainSemantics: maintainSemantics,
    maintainInteractivity: maintainInteractivity,
    child: this,
  );

  Container decorate({
    Key? key,
    AlignmentGeometry? alignment,
    EdgeInsetsGeometry? padding,
    Color? color,
    Decoration? decoration,
    Decoration? foregroundDecoration,
    double? width,
    double? height,
    BoxConstraints? constraints,
    EdgeInsetsGeometry? margin,
    Matrix4? transform,
    AlignmentGeometry? transformAlignment,
    Widget? child,
    Clip clipBehavior = Clip.none,
  }) => Container(
    key: key,
    alignment: alignment,
    margin: margin,
    padding: padding,
    color: color,
    decoration: decoration,
    foregroundDecoration: foregroundDecoration,
    width: width,
    height: height,
    constraints: constraints,
    transform: transform,
    transformAlignment: transformAlignment,
    clipBehavior: clipBehavior,
    child: this,
  );

  SizedBox resize({Key? key, double? width, double? height}) =>
      SizedBox(key: key, width: width?.w, height: height?.h, child: this);

  SizedBox squared(double side, {Key? key}) =>
      SizedBox(key: key, width: side.w, height: side.h, child: this);

  Flexible flexible({Key? key, int flex = 1, FlexFit fit = FlexFit.loose}) =>
      Flexible(key: key, flex: flex, fit: fit, child: this);

  Expanded expanded({Key? key, int flex = 1}) => Expanded(key: key, flex: flex, child: this);

  Align align(AlignmentGeometry alignment, {Key? key, double? widthFactor, double? heightFactor}) =>
      Align(
        key: key,
        alignment: alignment,
        widthFactor: widthFactor,
        heightFactor: heightFactor,
        child: this,
      );

  RefreshIndicator onRefresh(
    Future<void> Function()? onRefresh, {
    Key? key,
    double displacement = 40.0,
    double edgeOffset = 0.0,
    Color? color,
    Color? backgroundColor,
    bool Function(ScrollNotification) notificationPredicate = defaultScrollNotificationPredicate,
    String? semanticsLabel,
    String? semanticsValue,
    double strokeWidth = RefreshProgressIndicator.defaultStrokeWidth,
    RefreshIndicatorTriggerMode triggerMode = RefreshIndicatorTriggerMode.onEdge,
  }) => RefreshIndicator(
    displacement: displacement,
    edgeOffset: edgeOffset,
    onRefresh:
        onRefresh ??
        () {
          return Future.value();
        },
    color: color,
    backgroundColor: backgroundColor,
    notificationPredicate: notificationPredicate,
    semanticsLabel: semanticsLabel,
    semanticsValue: semanticsValue,
    strokeWidth: strokeWidth,
    triggerMode: triggerMode,
    child: this,
  );
}
