import 'package:material_ui/material_ui.dart';

enum InputFieldType {
  name('ФИО', Icons.person_outline, TextInputType.name),
  email('Email', Icons.mail_outline, TextInputType.emailAddress),
  password('Пароль', Icons.security, TextInputType.visiblePassword),
  confirmation(
    'Повторите пароль',
    Icons.security,
    TextInputType.visiblePassword,
  );

  const InputFieldType(this.label, this.icon, this.keyboardType);

  final String label;
  final IconData icon;
  final TextInputType keyboardType;

  bool get isPassword => this == password || this == confirmation;
}

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.type,
    required this.controller,
    this.focusNode,
    this.nextFocus,
    this.onSubmit,
    this.passwordController,
  }) : assert(
         type != InputFieldType.confirmation || passwordController != null,
       );

  final InputFieldType type;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final VoidCallback? onSubmit;
  final TextEditingController? passwordController;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  static final _namePattern = RegExp(r'^\p{L}+(?: +\p{L}+)*$', unicode: true);
  static final _emailPattern = RegExp(
    r'^[^\s@.]+(?:\.[^\s@.]+)*@[^\s@.]+(?:\.[^\s@.]+)+$',
  );
  static final _letter = RegExp(r'\p{L}', unicode: true);
  static final _digit = RegExp(r'[0-9]');
  static final _special = RegExp(r'[+_\-]');

  bool _hideText = true;

  String? _validate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Заполните поле';
    }

    return switch (widget.type) {
      InputFieldType.name =>
        _namePattern.hasMatch(value.trim())
            ? null
            : 'Используйте только буквы и пробелы',
      InputFieldType.email =>
        _emailPattern.hasMatch(value.trim())
            ? null
            : 'Введите email в формате name@example.ru',
      InputFieldType.password =>
        value.runes.length >= 6 &&
                _letter.hasMatch(value) &&
                _digit.hasMatch(value) &&
                _special.hasMatch(value)
            ? null
            : 'Нужно от 6 символов, включая букву, цифру и один из +, _, -',
      InputFieldType.confirmation =>
        value == widget.passwordController!.text ? null : 'Пароли не совпадают',
    };
  }

  @override
  Widget build(BuildContext context) {
    final type = widget.type;

    return TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      keyboardType: type.keyboardType,
      textCapitalization: type == InputFieldType.name
          ? TextCapitalization.words
          : TextCapitalization.none,
      obscureText: type.isPassword && _hideText,
      autocorrect: !type.isPassword && type != InputFieldType.email,
      enableSuggestions: !type.isPassword,
      textInputAction: widget.nextFocus == null
          ? TextInputAction.done
          : TextInputAction.next,
      onEditingComplete: widget.nextFocus?.requestFocus,
      onFieldSubmitted: widget.onSubmit == null
          ? null
          : (_) => widget.onSubmit!(),
      validator: _validate,
      decoration: InputDecoration(
        labelText: type.label,
        prefixIcon: Icon(type.icon),
        suffixIcon: type.isPassword
            ? IconButton(
                tooltip: _hideText ? 'Показать пароль' : 'Скрыть пароль',
                icon: Icon(
                  _hideText
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
                onPressed: () => setState(() => _hideText = !_hideText),
              )
            : null,
      ),
    );
  }
}
