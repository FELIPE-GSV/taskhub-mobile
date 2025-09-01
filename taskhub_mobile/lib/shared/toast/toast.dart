import 'package:flutter/material.dart';

class ShowToast {
  void _showToast(
    BuildContext context,
    String message,
    Color color,
    Color backgroundColor,
    IconData icon,
  ) {
    final width = MediaQuery.of(context).size.width;
    final fontSize = (width * 0.04).clamp(12.0, 16.0);
    final iconSize = (width * 0.06).clamp(16.0, 24.0);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: backgroundColor,
        duration: const Duration(milliseconds: 800),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: 10),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                message,
                style: TextStyle(
                  color: color,
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Icon(icon, color: color, size: iconSize),
          ],
        ),
      ),
    );
  }

  void toastSuccess(BuildContext context, String message) {
    _showToast(
      context,
      message,
      const Color.fromRGBO(29, 167, 80, 1),
      const Color.fromRGBO(202, 241, 216, 1),
      Icons.check,
    );
  }

  void toastError(BuildContext context, String message) {
    _showToast(
      context,
      message,
      const Color.fromRGBO(217, 52, 43, 1),
      const Color.fromRGBO(255, 208, 206, 1),
      Icons.error,
    );
  }

  void toastWarning(BuildContext context, String message) {
    _showToast(
      context,
      message,
      const Color.fromRGBO(199, 152, 7, 1),
      const Color.fromRGBO(250, 237, 196, 1),
      Icons.info,
    );
  }
}
