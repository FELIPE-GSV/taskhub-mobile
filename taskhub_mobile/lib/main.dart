import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:taskhub_mobile/routes/routes.dart';
import 'package:taskhub_mobile/screens/login_screen/login_screen.dart';
import 'package:taskhub_mobile/screens/register_screen/register_screen.dart';
import 'package:taskhub_mobile/services/local_storage/local_storage.dart';
import 'package:taskhub_mobile/shared/bottom_navigator/bottom_navigator.dart';
import 'package:taskhub_mobile/themes/app_theme.dart';
import 'package:taskhub_mobile/themes/theme_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
    _,
  ) {
    runApp(
      ChangeNotifierProvider(
        create: (_) => ThemeController()..load(),
        child: const MyApp(),
      ),
    );
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = context.watch<ThemeController>().mode;

    Future<String?> getURLtoken() async {
      return await LocalStorage().getString('token');
    }

    Future<Widget> renderComponents() async {
      String? token = await getURLtoken();
      if (token == null || token.isEmpty) {
        return const LoginScreen();
      } else {
        return const BottomNavigator();
      }
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: mode,
      builder: (context, child) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        final gradient = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors:
              isDark
                  ? const [
                    Color.fromRGBO(22, 37, 86, 1),
                    Color.fromRGBO(28, 57, 142, 1),
                  ]
                  : const [
                    Color.fromARGB(255, 239, 245, 255),
                    Color.fromARGB(255, 202, 238, 255),
                  ],
        );

        return DecoratedBox(
          decoration: BoxDecoration(gradient: gradient),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: FutureBuilder<Widget>(
        future: renderComponents(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text('Erro ao carregar o aplicativo.'));
          } else if (snapshot.hasData) {
            return snapshot.data!;
          } else {
            return const Center(child: Text('Erro desconhecido.'));
          }
        },
      ),
      routes: {
        AppRoutes.register: (ctx) => const RegisterScreen(),
        AppRoutes.login: (ctx) => const LoginScreen(),
        AppRoutes.home: (ctx) => const BottomNavigator(),
      },
    );
  }
}
