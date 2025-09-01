import 'package:flutter/material.dart';

class InputForm extends StatefulWidget {
  final String labelText;
  final String hintText;
  final TextEditingController controlerText;
  final bool isPassword;

  const InputForm({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.controlerText,
    this.isPassword = false,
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
