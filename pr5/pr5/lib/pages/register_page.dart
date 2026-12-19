import 'package:material_ui/material_ui.dart';

import '../widgets/text_field.dart';
import 'profile_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _confirmationFocus = FocusNode();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmation.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _confirmationFocus.dispose();
    super.dispose();
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    final name = _name.text.trim();
    final email = _email.text.trim();

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => ProfilePage(name: name, email: email),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Регистрация')),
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
                  CustomTextFormField(
                    type: InputFieldType.name,
                    controller: _name,
                    nextFocus: _emailFocus,
                  ),
                  const SizedBox(height: 12),
                  CustomTextFormField(
                    type: InputFieldType.email,
                    controller: _email,
                    focusNode: _emailFocus,
                    nextFocus: _passwordFocus,
                  ),
                  const SizedBox(height: 12),
                  CustomTextFormField(
                    type: InputFieldType.password,
                    controller: _password,
                    focusNode: _passwordFocus,
                    nextFocus: _confirmationFocus,
                  ),
                  const SizedBox(height: 12),
                  CustomTextFormField(
                    type: InputFieldType.confirmation,
                    controller: _confirmation,
                    focusNode: _confirmationFocus,
                    passwordController: _password,
                    onSubmit: _register,
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: FilledButton(
                      onPressed: _register,
                      child: const Text('Зарегистрироваться'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Уже есть аккаунт? Войдите'),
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
