import 'package:material_ui/material_ui.dart';

import '../widgets/text_field.dart';
import 'profile_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _passwordFocus = FocusNode();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _signIn() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    _password.clear();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProfilePage(email: _email.text.trim()),
      ),
    );
  }

  void _showPasswordHelp() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Забыли пароль?'),
        content: const Text(
          'В учебной версии вход проверяет формат данных. '
          'Введите любой пароль, который соответствует требованиям формы.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Понятно'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Form(
              key: _formKey,
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                children: [
                  Text(
                    'Добро пожаловать!',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text('Войдите в свой аккаунт или создайте новый'),
                  const SizedBox(height: 24),
                  CustomTextFormField(
                    type: InputFieldType.email,
                    controller: _email,
                    nextFocus: _passwordFocus,
                  ),
                  const SizedBox(height: 12),
                  CustomTextFormField(
                    type: InputFieldType.password,
                    controller: _password,
                    focusNode: _passwordFocus,
                    onSubmit: _signIn,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: _showPasswordHelp,
                      child: const Text('Забыли пароль?'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: FilledButton(
                      onPressed: _signIn,
                      child: const Text('Войти'),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const RegisterPage(),
                          ),
                        );
                      },
                      child: const Text('Нет аккаунта? Зарегистрируйтесь'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
