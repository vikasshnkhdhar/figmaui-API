import 'package:flutter/cupertino.dart';

import '../main.dart';
import 'app_config.dart';

void main() {

  AppConfig.setEnvironment(Environment.dev);
  runApp(const MyApp());
}