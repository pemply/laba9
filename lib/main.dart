import 'package:flutter/material.dart';

void main() {
  runApp(const AuthApp());
}

class AuthApp extends StatelessWidget {
  const AuthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auth Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

        // Стиль для TextField
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(width: 2),
          ),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(44),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            textStyle: const TextStyle(fontSize: 14),
          ),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// ================== ЕКРАН АВТОРИЗАЦІЇ ==================

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final loginController = TextEditingController();
  final passwordController = TextEditingController();

  String? loginError;
  String? passwordError;

  void _validate() {
    setState(() {
      loginError =
      loginController.text.isEmpty ? 'Поле не може бути порожнім' : null;
      passwordError =
      passwordController.text.isEmpty ? 'Поле не може бути порожнім' : null;
    });
  }

  @override
  void dispose() {
    loginController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Авторизація'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            // Логотип (Image)
            const Center(
              child: Image(
                image: AssetImage('assets/logo.png'),
                height: 120,
              ),
            ),
            const SizedBox(height: 32),

            TextField(
              controller: loginController,
              decoration: InputDecoration(
                labelText: 'Логін / Email',
                prefixIcon: const Icon(Icons.person),
                errorText: loginError,
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Пароль',
                prefixIcon: const Icon(Icons.lock),
                errorText: passwordError,
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _validate,
              child: const Text('Увійти'),
            ),
            const SizedBox(height: 12),

            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RegisterScreen(),
                  ),
                );
              },
              child: const Text('Створити акаунт'),
            ),
            const SizedBox(height: 8),

            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ResetPasswordScreen(),
                    ),
                  );
                },
                child: const Text('Забули пароль?'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================== ЕКРАН РЕЄСТРАЦІЇ ==================

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final loginController = TextEditingController();
  final passwordController = TextEditingController();

  String? nameError;
  String? loginError;
  String? passwordError;

  void _validate() {
    setState(() {
      nameError =
      nameController.text.isEmpty ? 'Поле не може бути порожнім' : null;
      loginError =
      loginController.text.isEmpty ? 'Поле не може бути порожнім' : null;
      passwordError =
      passwordController.text.isEmpty ? 'Поле не може бути порожнім' : null;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    loginController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Реєстрація'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(child: Icon(Icons.person_add, size: 80)),
            const SizedBox(height: 24),

            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Імʼя користувача',
                prefixIcon: const Icon(Icons.badge),
                errorText: nameError,
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: loginController,
              decoration: InputDecoration(
                labelText: 'Логін / Email',
                prefixIcon: const Icon(Icons.person),
                errorText: loginError,
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Пароль',
                prefixIcon: const Icon(Icons.lock),
                errorText: passwordError,
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _validate,
              child: const Text('Зареєструватися'),
            ),
            const SizedBox(height: 12),

            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Повернутися до входу'),
            ),
          ],
        ),
      ),
    );
  }
}

// ================== ЕКРАН ВІДНОВЛЕННЯ ПАРОЛЮ ==================

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final loginController = TextEditingController();
  String? loginError;

  void _validate() {
    setState(() {
      loginError =
      loginController.text.isEmpty ? 'Поле не може бути порожнім' : null;
    });
  }

  @override
  void dispose() {
    loginController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Відновлення паролю'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(child: Icon(Icons.lock_reset, size: 80)),
            const SizedBox(height: 24),

            TextField(
              controller: loginController,
              decoration: InputDecoration(
                labelText: 'Логін або Email',
                prefixIcon: const Icon(Icons.email),
                errorText: loginError,
              ),
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _validate,
              child: const Text('Скинути пароль'),
            ),
            const SizedBox(height: 8),

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Повернутися до входу'),
            ),
          ],
        ),
      ),
    );
  }
}
