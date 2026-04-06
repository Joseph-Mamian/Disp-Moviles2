import 'package:ejemplo/providers/color_provider.dart';
import 'package:ejemplo/providers/dark_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int valueDark = ref.watch(darkProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Text("Hola settings."),
            RadioListTile(
              value: 0,
              groupValue: valueDark,
              title: Text("Light"),
              onChanged: (value) {
                ref.read(darkProvider.notifier).state = value!;
              },
            ),
            RadioListTile(
              value: 1,
              groupValue: valueDark,
              title: Text("Oscuro"),
              onChanged: (value) {
                ref.read(darkProvider.notifier).state = value!;
              },
            ),
            RadioGroup(
              onChanged: (value) {
              },
              child: Column(
                children: [
                  ListTile(
                    title: Text("Color numero 0"),
                    onTap: () {
                      ref.read(colorChange.notifier).changeColor(0);
                    },
                  ),
                  ListTile(
                    title: Text("Color numero 1"),
                    onTap: () {
                      ref.read(colorChange.notifier).changeColor(1);
                    },
                  ),
                  ListTile(
                    title: Text("Color numero 2"),
                    onTap: () {
                      ref.read(colorChange.notifier).changeColor(2);
                    },
                  ),
                  ListTile(
                    title: Text("Color numero 3"),
                    onTap: () {
                      ref.read(colorChange.notifier).changeColor(3);
                    },
                  ),
                  ListTile(
                    title: Text("Color numero 4"),
                    onTap: () {
                      ref.read(colorChange.notifier).changeColor(4);
                    },
                  ),
                  ListTile(
                    title: Text("Color numero 5"),
                    onTap: () {
                      ref.read(colorChange.notifier).changeColor(5);
                    },
                  ),
                  ListTile(
                    title: Text("Color numero 6"),
                    onTap: () {
                      ref.read(colorChange.notifier).changeColor(6);
                    },
                  ),
                  ListTile(
                    title: Text("Color numero 7"),
                    onTap: () {
                      ref.read(colorChange.notifier).changeColor(7);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      )
    );
  }
}