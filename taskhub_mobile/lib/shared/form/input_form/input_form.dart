import 'package:flutter/material.dart';

class InputForm extends StatefulWidget {
  final String labelText;
  final String hintText;
  final TextEditingController controlerText;
  final bool isPassword;
  final bool isEmail;

  const InputForm({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.controlerText,
    this.isPassword = false,
    this.isEmail = false,
  });

  @override
  State<InputForm> createState() => _InputFormState();
}

class _InputFormState extends State<InputForm> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    if (!widget.isPassword) {
      _obscureText = false;
    }
  }

  String? _emailValidator(String? value) {
    if (value == null || value.isEmpty) return "Digite seu e-mail";
    const pattern = r'^[\w\.-]+@[\w\.-]+\.\w+$';
    if (!RegExp(pattern).hasMatch(value)) return "E-mail inválido";
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.labelText,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 15),
        ),
        const SizedBox(height: 4),
        TextFormField(
          controller: widget.controlerText,
          obscureText: _obscureText,
          keyboardType:
              widget.isEmail ? TextInputType.emailAddress : TextInputType.text,
          autocorrect: !widget.isEmail,
          enableSuggestions: !widget.isEmail,
          validator: widget.isEmail ? _emailValidator : null,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            hintText: widget.hintText,
            suffixIcon:
                widget.isPassword
                    ? IconButton(
                      icon: Icon(
                        _obscureText ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                    )
                    : null,
          ),
        ),
      ],
    );
  }
}
