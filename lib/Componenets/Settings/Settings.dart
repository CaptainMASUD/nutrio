import 'package:flutter/material.dart';
import '../Login_and_Register/Login.dart'; // showNutrioSnackBar & NutrioSnack
import '../Profile/Profile.dart';          // ProfilePage
import '../../Layout.dart';                // themeModeNotifier

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  bool _reminders = true;
  late bool _darkMode;

  @override
  void initState() {
    super.initState();
    _darkMode = themeModeNotifier.value == ThemeMode.dark;
  }

  void _logout(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Account',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: cs.primaryContainer,
                child: const Icon(Icons.person_rounded),
              ),
              title: const Text('Your profile'),
              subtitle: const Text('Edit name and basic info'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfilePage(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Notifications',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Push notifications'),
                  subtitle: const Text('General updates and tips'),
                  value: _notifications,
                  secondary: const Icon(Icons.notifications_rounded),
                  onChanged: (v) {
                    setState(() => _notifications = v);
                    showNutrioSnackBar(
                      context,
                      message:
                      v ? 'Notifications enabled' : 'Notifications disabled',
                      type: NutrioSnack.info,
                    );
                  },
                ),
                const Divider(height: 0),
                SwitchListTile(
                  title: const Text('Daily health reminders'),
                  subtitle: const Text('Drink water, move, and check in'),
                  value: _reminders,
                  secondary: const Icon(Icons.alarm_rounded),
                  onChanged: (v) {
                    setState(() => _reminders = v);
                    showNutrioSnackBar(
                      context,
                      message: v
                          ? 'Daily reminders enabled'
                          : 'Daily reminders disabled',
                      type: NutrioSnack.info,
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Appearance',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Card(
            child: SwitchListTile(
              title: const Text('Dark mode'),
              subtitle: const Text('Switch between light and dark theme'),
              value: _darkMode,
              secondary: const Icon(Icons.dark_mode_rounded),
              onChanged: (v) {
                setState(() => _darkMode = v);
                themeModeNotifier.value =
                v ? ThemeMode.dark : ThemeMode.light;
                showNutrioSnackBar(
                  context,
                  message:
                  v ? 'Dark mode enabled' : 'Dark mode disabled',
                  type: NutrioSnack.info,
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Other',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.lock_rounded),
                  title: const Text('Privacy & security'),
                  onTap: () {
                    showNutrioSnackBar(
                      context,
                      message: 'Privacy settings coming soon',
                      type: NutrioSnack.info,
                    );
                  },
                ),
                const Divider(height: 0),
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded),
                  title: const Text('About Nutrio'),
                  subtitle: const Text('Version 0.1.0 demo'),
                  onTap: () {
                    showNutrioSnackBar(
                      context,
                      message:
                      'Nutrio demo app for login, health check, chatbot & settings UI.',
                      type: NutrioSnack.info,
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: cs.error,
                foregroundColor: cs.onError,
                padding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () => _logout(context),
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Log out'),
            ),
          ),
        ],
      ),
    );
  }
}
