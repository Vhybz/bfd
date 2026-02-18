import 'package:bfd/theme/theme_notifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Consumer<ThemeNotifier>( // Corrected Syntax
              builder: (context, notifier, child) => SwitchListTile(
                title: const Text('Dark Mode'),
                value: notifier.darkTheme,
                onChanged: (val) {
                  notifier.toggleTheme();
                },
              ),
            ),
            const Divider(),
            SwitchListTile(
              title: const Text('Push Notifications'),
              value: true, // Placeholder value
              onChanged: (val) {
                // Handle notification settings change
              },
            ),
            SwitchListTile(
              title: const Text('Email Notifications'),
              value: false, // Placeholder value
              onChanged: (val) {
                // Handle notification settings change
              },
            ),
          ],
        ),
      ),
    );
  }
}