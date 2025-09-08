import 'package:flutter/material.dart';

class Helpers {
  double getWidthPage(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return screenWidth;
  }

  double getHeightPage(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return screenHeight;
  }

  IconData getIconTheme(BuildContext ctx) {
    final isDark = Theme.of(ctx).brightness == Brightness.dark;
    if (isDark) {
      return Icons.dark_mode_outlined;
    } else {
      return Icons.light_mode_outlined;
    }
  }

  void showLoaderDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      builder:
          (_) => const Center(
            child: CircularProgressIndicator(
              color: Color.fromRGBO(26, 104, 156, 1),
            ),
          ),
    );
  }

  void removerLoaderDialog(BuildContext context) =>
      Navigator.of(context, rootNavigator: true).pop();
}

class HexColor extends Color {
  static int _getColorFromHex(String hexColor) {
    hexColor = hexColor.toUpperCase().replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF" + hexColor;
    }
    return int.parse(hexColor, radix: 16);
  }

  HexColor(final String hexColor) : super(_getColorFromHex(hexColor));
}

class ColorsSystem {
  Color colorsSubTitleCard(BuildContext ctx) {
    final isDark = Theme.of(ctx).brightness == Brightness.dark;
    if (isDark) {
      return Color.fromRGBO(144, 192, 249, 1);
    } else {
      return Color.fromRGBO(70, 96, 251, 1);
    }
  }

  Color colorsTitleCard(BuildContext ctx) {
    final isDark = Theme.of(ctx).brightness == Brightness.dark;
    if (isDark) {
      return Colors.white;
    } else {
      return Color.fromRGBO(67, 79, 156, 1);
    }
  }

  Color getBorderSectionColor(BuildContext ctx) {
    final isDark = Theme.of(ctx).brightness == Brightness.dark;
    if (isDark) {
      return Color.fromRGBO(58, 86, 251, 1);
    } else {
      return Color.fromRGBO(220, 234, 254, 1);
    }
  }

  Color getBackgroundSectionColor(BuildContext ctx) {
    final isDark = Theme.of(ctx).brightness == Brightness.dark;
    if (isDark) {
      return Color.fromRGBO(35, 47, 100, 1);
    } else {
      return Color.fromRGBO(247, 251, 255, 1);
    }
  }
}
