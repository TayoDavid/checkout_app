import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:checkout_app/app.dart';
import 'package:checkout_app/utils/env_config.dart';

void main() async {
  await dotenv.load(fileName: Environment.envFile);

  final app = HabariPayApp.initialize(
    baseUrl: Environment.baseUrl,
    privateKey: Environment.secretKey,
  );
  runApp(app);
}
