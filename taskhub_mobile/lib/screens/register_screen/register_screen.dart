import 'package:flutter/material.dart';
import 'package:taskhub_mobile/helpers/helpers.dart';
import 'package:taskhub_mobile/services/authentication/authentication.dart';
import 'package:taskhub_mobile/shared/form/input_form/input_form.dart';
import 'package:taskhub_mobile/shared/toast/toast.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late TextEditingController controllerFirstName;
  late TextEditingController controllerLastName;
  late TextEditingController controllerEmail;
  late TextEditingController controllerPassword;
  late TextEditingController controllerConfirmPassword;

  @override
  void initState() {
    super.initState();
    controllerEmail = TextEditingController(text: "");
    controllerPassword = TextEditingController(text: "");
    controllerFirstName = TextEditingController(text: "");
    controllerLastName = TextEditingController(text: "");
    controllerConfirmPassword = TextEditingController(text: "");
  }

  @override
  Widget build(BuildContext context) {
    double widthPage = Helpers().getWidthPage(context);

    void _register() async {
      if (controllerFirstName.text.isEmpty ||
          controllerLastName.text.isEmpty ||
          controllerEmail.text.isEmpty ||
          controllerPassword.text.isEmpty ||
          controllerConfirmPassword.text.isEmpty) {
        ShowToast().toastWarning(context, 'Informe todos os campos!');
        return;
      }

      if (controllerPassword.text != controllerConfirmPassword.text) {
        ShowToast().toastWarning(context, 'Senhas diferentes!');
        return;
      }

      if (controllerPassword.text.length < 6) {
        ShowToast().toastWarning(context, 'Senha muito curta! (6+ caracteres)');
        return;
      }

      if (controllerEmail.text.contains("@") == false) {
        ShowToast().toastWarning(context, 'Email inválido!');
        return;
      }

      Helpers().showLoaderDialog(context);
      await Authentication()
          .register(
            controllerEmail.text,
            controllerPassword.text,
            controllerFirstName.text,
            controllerLastName.text,
          )
          .then((res) {
            Helpers().removerLoaderDialog(context);
            ShowToast().toastSuccess(context, 'Usuário registrado!');
            Navigator.of(context).pushNamed('/login');
          })
          .catchError((error) {
            Helpers().removerLoaderDialog(context);
            ShowToast().toastWarning(context, error.toString());
          });
    }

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
              child: Icon(Icons.people_alt_outlined, color: Colors.white),
            ),
            Text(
              "TaskHub",
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.w600),
            ),
            Text(
              "Crie sua conta e comece a se organizar",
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
                width: widthPage * 0.9,
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 20,
                    vertical: 40,
                  ),
                  child: Column(
                    spacing: 8,
                    children: [
                      Text(
                        "Criar Conta",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Junte-se ao TaskHub hoje",
                        style: TextStyle(color: Colors.blue.shade300),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: Column(
                          spacing: 10,
                          children: [
                            InputForm(
                              labelText: "Primeiro nome",
                              hintText: "Seu primeiro nome",
                              controlerText: controllerFirstName,
                            ),
                            InputForm(
                              labelText: "Sobrenome",
                              hintText: "Seu sobrenome",
                              controlerText: controllerLastName,
                            ),
                            InputForm(
                              labelText: "Email",
                              hintText: "seu@email.com",
                              controlerText: controllerEmail,
                              isEmail: true,
                            ),
                            InputForm(
                              labelText: "Senha",
                              hintText: "Sua senha",
                              isPassword: true,
                              controlerText: controllerPassword,
                            ),
                            InputForm(
                              labelText: "Confirmar Senha",
                              hintText: "Sua senha",
                              isPassword: true,
                              controlerText: controllerConfirmPassword,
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
                                onPressed: () => _register(),
                                child: Text(
                                  "Criar conta",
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
                                  () =>
                                      Navigator.of(context).pushNamed('/login'),
                              child: Text(
                                "Já tem uma conta? Entre aqui!",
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
