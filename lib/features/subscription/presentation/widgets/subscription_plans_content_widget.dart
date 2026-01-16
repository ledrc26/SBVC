import 'package:flutter/material.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/core/widgets/app_card_widget.dart';

class SubscriptionPlansContentWidget extends StatefulWidget {
  const SubscriptionPlansContentWidget({super.key});

  @override
  State<SubscriptionPlansContentWidget> createState() => _SubscriptionPlansContentWidgetState();
}

class _SubscriptionPlansContentWidgetState extends State<SubscriptionPlansContentWidget> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Planes disponibles",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold
              ),
            ),
            Text(
              "Actualmente tienes el plan gratutito. Puedes mejorarlo.",
              style: TextStyle(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 20),
            AppCardWidget(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Plan premium",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Acceso a los filtros avanzados por 30 dias.",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black.withAlpha(178),
                      height: 1.4
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "\$20.00 MXN",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "30 días",
                        style: TextStyle(
                          fontSize: 15,
                          color: Color(0xDD000000),
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 18),
                  DefaultButtonWidget(
                    margin: EdgeInsets.symmetric(vertical: 12),
                    color: Colors.blue,
                    text: "Seleccionar",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w600
                    ),
                    icon: const Icon(
                      Icons.checklist,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.payment);
                    },
                  )

                ],
              )
            )
          ],
        ),
      )
    );
  }
}