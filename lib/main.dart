import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Текст сайту потрапляє в DOM: його бачать скрінрідери й пошукові системи.
  SemanticsBinding.instance.ensureSemantics();
  runApp(const MironStudioApp());
}
