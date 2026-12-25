import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';

/// Чи людина зараз ходить сторінкою з клавіатури (як `:focus-visible` у CSS).
/// Рамка фокуса потрібна після Tab, але не після кліку мишею.
abstract final class KeyboardNav {
  static bool _active = false;
  static bool get active => _active;

  static void attach() {
    HardwareKeyboard.instance.addHandler(_onKey);
    GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
  }

  static void detach() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointer);
  }

  static bool _onKey(KeyEvent event) {
    if (event.logicalKey == LogicalKeyboardKey.tab) _active = true;
    return false; // Подію обробляє Flutter, ми лише спостерігаємо.
  }

  static void _onPointer(PointerEvent event) {
    if (event is PointerDownEvent) _active = false;
  }
}
