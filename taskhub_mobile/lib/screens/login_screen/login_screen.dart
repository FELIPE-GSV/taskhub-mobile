import 'dart:js_interop';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:taskhub_mobile/helpers/helpers.dart';
import 'package:taskhub_mobile/services/authentication/authentication.dart';
import 'package:taskhub_mobile/services/local_storage/local_storage.dart';
import 'package:taskhub_mobile/shared/form/input_form/input_form.dart';
import 'package:taskhub_mobile/shared/toast/toast.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late TextEditingController controllerEmail;
  late TextEditingController controllerPassword;
  OverlayEntry? _overlayEntry;
  int attempts = 0;

  @override
  void initState() {
    super.initState();
    controllerEmail = TextEditingController();
    controllerPassword = TextEditingController();
  }

  @override
  void dispose() {
    controllerEmail.dispose();
    controllerPassword.dispose();
    _removeOverlay();
    super.dispose();
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void loginMethod(BuildContext ctx) {
    String email = controllerEmail.text;
    String password = controllerPassword.text;

    _removeOverlay();
    if (email.isEmpty || password.isEmpty) {
      ShowToast().toastWarning(context, 'Informe todos os campos!');
      return;
    }

    final overlay = Overlay.of(context, rootOverlay: true);
    _overlayEntry = OverlayEntry(
      builder:
          (context) => Stack(
            children: [
              ModalBarrier(
                dismissible: false,
                color: Colors.black.withOpacity(0.5),
              ),
              const Center(child: CircularProgressIndicator()),
            ],
          ),
    );
    overlay.insert(_overlayEntry!);

    Authentication()
        .login(email, password)
        .then((res) async {
          _removeOverlay();
          if (res.isNotEmpty && res['access'] != null) {
            String token = res['access'];
            await LocalStorage().saveString('token', token);
            if (!mounted) return;
            ShowToast().toastSuccess(context, 'Sucesso!');
            Navigator.of(context).pushNamed('/home');
          }
        })
        .catchError((e) {
          _removeOverlay();
          print(e);
          // ShowToast().toastWarning(context, error["detail"]);
        });
  }

  @override
  Widget build(BuildContext context) {
    double widthPage = Helpers().getWidthPage(context);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 15,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                color: Colors.blue.shade700,
              ),
              width: 60,
              height: 60,
              child: Icon(
                Icons.check_circle_outline_sharp,
                color: Colors.white,
              ),
            ),
            Text(
              "TaskHub",
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.w600),
            ),
            Text(
              "Organize suas tarefas com eficiência",
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(fontSize: 15),
            ),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              color: Theme.of(context).cardColor,
              child: SizedBox(
                width: widthPage * 0.8,
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 20,
                    vertical: 40,
                  ),
                  child: Column(
                    spacing: 8,
                    children: [
                      Text(
                        "Entrar",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Acesse sua conta TaskHub",
                        style: TextStyle(color: Colors.blue.shade300),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: Column(
                          spacing: 10,
                          children: [
                            InputForm(
                              labelText: "Email",
                              hintText: "seu@email.com",
                              controlerText: controllerEmail,
                            ),
                            InputForm(
                              labelText: "Senha",
                              hintText: "Senha",
                              controlerText: controllerPassword,
                              isPassword: true,
                            ),
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  backgroundColor: const Color.fromRGBO(
                                    59,
                                    130,
                                    246,
                                    1,
                                  ),
                                ),
                                onPressed: () => loginMethod(context),
                                child: Text(
                                  "Entrar",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            InkWell(
                              onTap:
                                  () => Navigator.of(
                                    context,
                                  ).pushNamed('/register'),
                              child: Text(
                                "Não tem uma conta? Cadastre-se",
                                style: TextStyle(
                                  color: Colors.blue.shade700,
                                  decoration: TextDecoration.underline,
                                  decorationThickness: 2,
                                  decorationColor: Colors.blue.shade700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
