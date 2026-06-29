import 'package:bookia/core/local/shared_pref.dart';

import 'app.dart';
import 'package:bookia/core/service/mathod/api_provider.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart' hide Router;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ApiProvider.init();
  await SharedPref.init();
  runApp(DevicePreview(enabled: false, builder: (context) => const MainApp()));
}
