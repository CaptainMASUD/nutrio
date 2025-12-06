import 'package:flutter/material.dart';

enum NutrioSnack { success, info, warning, error }

void showNutrioSnackBar(
    BuildContext context, {
      required String message,
      NutrioSnack type = NutrioSnack.info,
      String? actionLabel,
      VoidCallback? onAction,
    }) {
  final cs = Theme.of(context).colorScheme;

  Color bg;
  Color fg;
  IconData icon;

  switch (type) {
    case NutrioSnack.success:
      bg = cs.primaryContainer;
      fg = cs.onPrimaryContainer;
      icon = Icons.check_circle_rounded;
      break;
    case NutrioSnack.info:
      bg = cs.tertiaryContainer;
      fg = cs.onTertiaryContainer;
      icon = Icons.info_rounded;
      break;
    case NutrioSnack.warning:
      bg = cs.secondaryContainer;
      fg = cs.onSecondaryContainer;
      icon = Icons.warning_amber_rounded;
      break;
    case NutrioSnack.error:
      bg = cs.errorContainer;
      fg = cs.onErrorContainer;
      icon = Icons.error_rounded;
      break;
  }

  final snackBar = SnackBar(
    backgroundColor: bg,
    content: Row(
      children: [
        Icon(icon, size: 22, color: fg),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            message,
            style: TextStyle(color: fg),
          ),
        ),
      ],
    ),
    action: (actionLabel != null && onAction != null)
        ? SnackBarAction(
      label: actionLabel,
      onPressed: onAction,
      textColor: fg,
    )
        : null,
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  );

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(snackBar);
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
              children: [
                const SizedBox(height: 16),
                NutrioLogo(
                  cs: cs,
                  subtitle: 'Eat better. Live better.',
                ),
                const SizedBox(height: 24),
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'Welcome back',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Log in to continue your Nutrio journey',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: cs.onSurfaceVariant),
                          ),
                          const SizedBox(height: 20),
                          TextFormField(
                            controller: _email,
                            keyboardType: TextInputType.emailAddress,
                            decoration:
                            const InputDecoration(labelText: 'Email'),
                            validator: _emailValidator,
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _password,
                            obscureText: true,
                            decoration:
                            const InputDecoration(labelText: 'Password'),
                            validator: (v) =>
                            (v == null || v.length < 6)
                                ? 'Min 6 characters'
                                : null,
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                                showNutrioSnackBar(
                                  context,
                                  message: 'Forgot password coming soon',
                                  type: NutrioSnack.info,
                                );
                              },
                              child: const Text('Forgot password?'),
                            ),
                          ),
                          const SizedBox(height: 4),
                          FilledButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                showNutrioSnackBar(
                                  context,
                                  message: 'Welcome back! Logging you in…',
                                  type: NutrioSnack.success,
                                );

                                Future.delayed(
                                  const Duration(milliseconds: 350),
                                      () {
                                    Navigator.pushReplacementNamed(
                                        context, '/home');
                                  },
                                );
                              }
                            },
                            child: const Text('Log In'),
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton.icon(
                            onPressed: () {
                              showNutrioSnackBar(
                                context,
                                message:
                                'Google sign-in is not wired up in this demo',
                                type: NutrioSnack.warning,
                              );
                            },
                            icon: const Icon(Icons.g_mobiledata_rounded),
                            label: const Text('Continue with Google'),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text("Don't have an account?"),
                              TextButton(
                                onPressed: () => Navigator
                                    .pushReplacementNamed(
                                    context, '/register'),
                                child: const Text('Create one'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String? _emailValidator(String? v) {
    if (v == null || v.isEmpty) return 'Email is required';
    final ok =
    RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v);
    return ok ? null : 'Enter a valid email';
  }
}

class NutrioLogo extends StatelessWidget {
  const NutrioLogo({
    super.key,
    required this.cs,
    required this.subtitle,
  });

  final ColorScheme cs;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 76,
          height: 76,
          decoration: BoxDecoration(
            color: cs.primaryContainer,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Center(
            child: Icon(Icons.restaurant_rounded, size: 40),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Nutrio',
          style: Theme.of(context)
              .textTheme
              .headlineMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: cs.onSurfaceVariant),
        ),
      ],
    );
  }
}
