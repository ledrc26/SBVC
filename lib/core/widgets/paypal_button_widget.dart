// Nombre: PayPalButtonWidget
// Versión: 6.0 - Texto configurable y tamaños custom

import 'package:flutter/material.dart';

class PayPalButtonWidget extends StatelessWidget {
  final Function() onPressed;

  final String label;

  final double width;
  final double height;
  final double radius;

  const PayPalButtonWidget({
    super.key,
    required this.onPressed,
    this.label = "",
    this.width = double.infinity,
    this.height = 50,
    this.radius = 8,
  });

  @override
  Widget build(BuildContext context) {
    const Color paypalYellow = Color(0xFFFFC439);
    const Color paypalYellowHover = Color(0xFFFFB700);

    const Color paypalBlueDark = Color(0xFF003087);
    const Color paypalBlueLight = Color(0xFF009CDE);

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: paypalYellow,
          elevation: 1.5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ).copyWith(
          overlayColor: WidgetStateProperty.all(
            paypalYellowHover.withAlpha(90),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 8),
            RichText(
              text: const TextSpan(
                text: 'Pay',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: paypalBlueDark,
                ),
                children: [
                  TextSpan(
                    text: 'Pal',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: paypalBlueLight,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
