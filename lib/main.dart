import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '1.CONFIG/Core/utils/shared/shared_preferences.dart';
import 'my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //*Inicializar SharedPreferences:
  LocalStorageService.prefs = await SharedPreferences.getInstance();

  runApp(const MyApp());
}
