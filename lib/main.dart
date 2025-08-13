import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:publisher/features/common/exports.dart';
import 'package:publisher/router.dart';
import 'package:publisher/theme.dart';

void main() async {
  await dotenv.load(fileName: ".env");
  runApp(MultiProvider(providers: providers, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flexlusi Publisher',
      theme: AppTheme.theme,
      routerConfig: appRouter,
    );
  }
}
