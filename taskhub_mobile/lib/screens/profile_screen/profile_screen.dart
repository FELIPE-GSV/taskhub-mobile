import 'package:flutter/material.dart';
import 'package:taskhub_mobile/helpers/helpers.dart';
import 'package:taskhub_mobile/screens/profile_screen/card_theme/card_theme.dart';
import 'package:taskhub_mobile/shared/cards/card_single/card_single.dart';
import 'package:taskhub_mobile/shared/section/section.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 15,
              children: [SizedBox(height: 10), CardThemeSystem()],
            ),
          ),
        ),
      ),
    );
  }
}
