import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskhub_mobile/helpers/helpers.dart';
import 'package:taskhub_mobile/shared/cards/card_single/card_single.dart';
import 'package:taskhub_mobile/shared/section/section.dart';
import 'package:taskhub_mobile/themes/theme_controller.dart';

class CardThemeSystem extends StatefulWidget {
  const CardThemeSystem({super.key});

  @override
  State<CardThemeSystem> createState() => _CardThemeSystemState();
}

class _CardThemeSystemState extends State<CardThemeSystem> {
  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ThemeController>();
    final isDark = controller.mode == ThemeMode.dark;
    final String messageCard = isDark ? "Ativado" : "Desativado";

    return CardSingle(
      title: "Aparência",
      subtitle: "Personalizar tema do aplicativo",
      icon: Icons.palette,
      child: Row(
        children: [
          Expanded(
            child: Section(
              isIconContainer: true,
              icon: Icon(
                Helpers().getIconTheme(context),
                color: ColorsSystem().colorsTitleCard(context),
              ),
              child: Expanded(
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Modo escuro",
                          style: TextStyle(
                            color: ColorsSystem().colorsTitleCard(context),
                          ),
                        ),
                        Text(
                          messageCard,
                          style: TextStyle(
                            color: ColorsSystem().colorsSubTitleCard(context),
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    Switch(
                      value: isDark,
                      onChanged: (v) {
                        controller.setMode(
                          v ? ThemeMode.dark : ThemeMode.light,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
