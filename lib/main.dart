import 'package:flutter/material.dart';

void main() {
  runApp(const FormsLabApp());
}

class FormsLabApp extends StatelessWidget {
  const FormsLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF2E5BFF),
    );

    return MaterialApp(
      title: 'Лаб 9 — Робота з формами',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 46),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginFormScreen(),
        '/register': (context) => const RegisterFormScreen(),
        '/forgot': (context) => const ForgotPasswordFormScreen(),
      },
    );
  }
}

bool _isValidEmail(String value) {
  final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  return regex.hasMatch(value.trim());
}

String? _validateRequired(String? value, String message) {
  if (value == null || value.trim().isEmpty) {
    return message;
  }
  return null;
}

String? _validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Введіть пароль';
  }
  if (value.length < 7) {
    return 'Пароль має містити не менше 7 символів';
  }
  return null;
}

String? _validateLoginOrEmail(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Введіть логін або електронну пошту';
  }
  final trimmed = value.trim();
  if (trimmed.contains('@') && !_isValidEmail(trimmed)) {
    return 'Некоректний формат електронної пошти';
  }
  if (!trimmed.contains('@') && trimmed.length < 3) {
    return 'Логін має містити мінімум 3 символи';
  }
  return null;
}

class FormHeader extends StatelessWidget {
  final String title;
  final IconData icon;

  const FormHeader({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        CircleAvatar(
          radius: 34,
          backgroundColor: scheme.primaryContainer,
          child: Icon(icon, size: 34, color: scheme.primary),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

/// 1. ЕКРАН АВТОРИЗАЦІЇ
class LoginFormScreen extends StatefulWidget {
  const LoginFormScreen({super.key});

  @override
  State<LoginFormScreen> createState() => _LoginFormScreenState();
}

class _LoginFormScreenState extends State<LoginFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Вхід виконано для "${_loginController.text.trim()}"'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Авторизація')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const FormHeader(
                title: 'Авторизація',
                icon: Icons.lock_person_outlined,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _loginController,
                decoration: const InputDecoration(
                  labelText: 'Логін або email',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: _validateLoginOrEmail,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Пароль (мін. 7 символів)',
                  prefixIcon: Icon(Icons.password_outlined),
                ),
                validator: _validatePassword,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/forgot'),
                  child: const Text('Відновити пароль'),
                ),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Увійти'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => Navigator.pushNamed(context, '/register'),
                child: const Text('Реєстрація'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 2. ЕКРАН РЕЄСТРАЦІЇ
class RegisterFormScreen extends StatefulWidget {
  const RegisterFormScreen({super.key});

  @override
  State<RegisterFormScreen> createState() => _RegisterFormScreenState();
}

class _RegisterFormScreenState extends State<RegisterFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Користувача "${_nameController.text.trim()}" зареєстровано',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Реєстрація')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const FormHeader(
                title: 'Реєстрація',
                icon: Icons.person_add_outlined,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Ім’я користувача',
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
                validator: (v) => _validateRequired(v, 'Введіть ім’я користувача'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _loginController,
                decoration: const InputDecoration(
                  labelText: 'Логін або email',
                  prefixIcon: Icon(Icons.alternate_email),
                ),
                validator: _validateLoginOrEmail,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Пароль (мін. 7 символів)',
                  prefixIcon: Icon(Icons.lock_outline),
                ),
                validator: _validatePassword,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Зареєструватися'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Назад до авторизації'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 3. ЕКРАН ВІДНОВЛЕННЯ ПАРОЛЮ
class ForgotPasswordFormScreen extends StatefulWidget {
  const ForgotPasswordFormScreen({super.key});

  @override
  State<ForgotPasswordFormScreen> createState() =>
      _ForgotPasswordFormScreenState();
}

class _ForgotPasswordFormScreenState extends State<ForgotPasswordFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _contactController = TextEditingController();

  @override
  void dispose() {
    _contactController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Запит на скид паролю надіслано для "${_contactController.text.trim()}"',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Відновлення паролю')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const FormHeader(
                title: 'Відновлення паролю',
                icon: Icons.mark_email_read_outlined,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _contactController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Логін або електронна пошта',
                  prefixIcon: Icon(Icons.mail_outline),
                ),
                validator: _validateLoginOrEmail,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Скинути пароль'),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Повернутися до авторизації'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}