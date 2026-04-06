import 'package:ejemplo/config/theme/app_theme.dart';
import 'package:ejemplo/presentation/screen/button/button_screen.dart';
import 'package:ejemplo/presentation/screen/card/card_screen.dart';
import 'package:ejemplo/presentation/screen/home/home.dart';
import 'package:ejemplo/presentation/screen/settings/settings.dart';
import 'package:ejemplo/providers/color_provider.dart';
import 'package:ejemplo/providers/dark_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Widgets', 
      initialRoute: '/', 
      theme: AppTheme(
        selectColor: ref.watch(colorChange),
        ).themeData(ref.watch(darkProvider)),
      routes: {
        '/': (context) => const Home(),
        'button': (context) => const ButtonScreen(),
        'card': (context) => const CardScreen(),
        'settings': (context) => const SettingsScreen(),
      }
    );
  }
}
