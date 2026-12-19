import 'package:material_ui/material_ui.dart';

import '../widgets/text_field.dart';
import 'sorting_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, this.name = '', required this.email});

  final String name;
  final String email;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.name);
  late final _email = TextEditingController(text: widget.email);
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

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    _name.text = _name.text.trim();
    _email.text = _email.text.trim();
    _password.clear();
    _confirmation.clear();
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(const SnackBar(content: Text('Профиль обновлён')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Профиль')),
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
                  vertical: 20,
                ),
                children: [
                  const Center(
                    child: CircleAvatar(
                      radius: 34,
                      child: Icon(Icons.person_outline, size: 36),
                    ),
                  ),
                  const SizedBox(height: 20),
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
                    onSubmit: _save,
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: FilledButton(
                      onPressed: _save,
                      child: const Text('Сохранить'),
                    ),
                  ),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const SortingPage(),
                          ),
                        );
                      },
                      child: const Text('К алгоритмам сортировки'),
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
