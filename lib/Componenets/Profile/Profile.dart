import 'package:flutter/material.dart';
import '../Login_and_Register/Login.dart'; // showNutrioSnackBar, NutrioSnack

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void _logout(BuildContext context) {
    // Clear navigation stack and go to login
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
    // Optional: small snackbar after navigation will be shown from Login page
    // but because context is disposed, we skip it here to avoid issues.
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: cs.primaryContainer,
                  child: const Icon(
                    Icons.person_rounded,
                    size: 42,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Masudul Alam',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  'user@nutrio.app',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Profile details',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.badge_rounded),
                  title: const Text('Name'),
                  subtitle: const Text('Masudul Alam'),
                  trailing: const Icon(Icons.edit_rounded),
                  onTap: () {
                    showNutrioSnackBar(
                      context,
                      message: 'Editing name is not implemented in this demo',
                      type: NutrioSnack.info,
                    );
                  },
                ),
                const Divider(height: 0),
                ListTile(
                  leading: const Icon(Icons.email_rounded),
                  title: const Text('Email'),
                  subtitle: const Text('user@nutrio.app'),
                  trailing: const Icon(Icons.edit_rounded),
                  onTap: () {
                    showNutrioSnackBar(
                      context,
                      message: 'Editing email is not implemented in this demo',
                      type: NutrioSnack.info,
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Health preferences',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.flag_rounded),
                  title: const Text('Goal'),
                  subtitle: const Text('Stay healthy and active'),
                  onTap: () {
                    showNutrioSnackBar(
                      context,
                      message:
                      'Goals customization will come in a later version.',
                      type: NutrioSnack.info,
                    );
                  },
                ),
                const Divider(height: 0),
                ListTile(
                  leading: const Icon(Icons.cake_rounded),
                  title: const Text('Age'),
                  subtitle: const Text('Not set'),
                  onTap: () {
                    showNutrioSnackBar(
                      context,
                      message: 'Age entry not implemented in this demo.',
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
