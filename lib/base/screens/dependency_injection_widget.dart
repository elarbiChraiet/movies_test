import '../dependencies/dependencies.dart';
import 'exports.dart';

abstract class DependencyInjectionWidget extends StatefulWidget {
  const DependencyInjectionWidget({super.key, required this.dependencies});

  final Dependencies? dependencies;

  @override
  createState() => _DependencyInjectionState();

  @protected
  Widget build(BuildContext context);
}

class _DependencyInjectionState extends State<DependencyInjectionWidget> {
  @override
  @protected
  void initState() {
    super.initState();
    widget.dependencies?.inject();
  }

  @override
  @protected
  Widget build(BuildContext context) => widget.build(context);
}
