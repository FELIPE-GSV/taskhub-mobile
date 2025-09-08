import 'package:flutter/material.dart';
import 'package:taskhub_mobile/helpers/helpers.dart';

class CardSingle extends StatelessWidget {
  final IconData? icon;
  final String? subtitle;
  final String title;
  final Widget child;

  const CardSingle({
    this.icon,
    this.subtitle,
    required this.title,
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    double widthPage = Helpers().getWidthPage(context);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Theme.of(context).cardColor,
      child: SizedBox(
        width: widthPage * 0.95,
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            children: [
              Row(
                spacing: 10,
                children: [
                  Icon(icon, color: ColorsSystem().colorsTitleCard(context)),
                  Text(
                    title,
                    style: TextStyle(
                      color: ColorsSystem().colorsTitleCard(context),
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              if (subtitle != null)
                Row(
                  children: [
                    Text(
                      subtitle!,
                      style: TextStyle(
                        color: ColorsSystem().colorsSubTitleCard(context),
                      ),
                    ),
                  ],
                ),
              SizedBox(height: 10),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
