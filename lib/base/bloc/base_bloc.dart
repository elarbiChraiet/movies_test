import 'package:flutter/widgets.dart'
    show WidgetsBinding, WidgetsBindingObserver, AppLifecycleState, mustCallSuper, protected;
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:generic_requester/generic_requester.dart' show Debugger;

abstract class BaseBloc<E, S> extends Bloc<E, S> with WidgetsBindingObserver {
  bool _isPaused = false;

  BaseBloc(super.initialState) {
    onInit();
  }

  @mustCallSuper
  void onInit() {
    WidgetsBinding.instance.addPostFrameCallback((_) => onReady());
    Debugger.yellow(() => "$runtimeType initialized");
    _observeLifecycle();
  }

  @mustCallSuper
  @protected
  void onReady() {
    Debugger.green(() => "$runtimeType ready");
  }

  @mustCallSuper
  void onDispose() async {
    _removeLifecycleObserver();
    await close();
    Debugger.red(() => "$runtimeType closed");
  }

  @protected
  @mustCallSuper
  void onPause() {
    if (_isPaused) return;
    _isPaused = true;
    Debugger.black(() => "$runtimeType paused at $time");
  }

  @protected
  @mustCallSuper
  void onResume() {
    if (!_isPaused) return;
    _isPaused = false;
    Debugger.white(() => "$runtimeType resumed at $time");
  }

  @protected
  void _observeLifecycle() => WidgetsBinding.instance.addObserver(this);

  @protected
  void _removeLifecycleObserver() => WidgetsBinding.instance.removeObserver(this);

  @override
  @protected
  void didChangeAppLifecycleState(AppLifecycleState state) => switch (state) {
    AppLifecycleState.resumed => onResume(),
    AppLifecycleState.paused || AppLifecycleState.inactive => onPause(),
    _ => null,
  };

  String get time => DateTime.now().toLocal().toString().split(' ')[1].substring(0, 8);
}
