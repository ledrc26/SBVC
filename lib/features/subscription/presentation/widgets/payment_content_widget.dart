import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/widgets/app_card_widget.dart';
import 'package:sbvc/core/widgets/paypal_button_widget.dart';
import 'package:sbvc/features/subscription/business/bloc/subscription_bloc.dart';
import 'package:sbvc/features/subscription/business/events/subscription_event.dart';

class PaymentContentWidget extends StatefulWidget {
  const PaymentContentWidget({super.key});

  @override
  State<PaymentContentWidget> createState() => _PaymentContentWidgetState();
}

class _PaymentContentWidgetState extends State<PaymentContentWidget> with WidgetsBindingObserver {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          SizedBox(height: 20),
          AppCardWidget(
            child: Column(
              children: [
                _infoRow("Plan:", "Plan premium"),
                SizedBox(height: 10),
                _infoRow("Duracion:", "30 días"),
                SizedBox(height: 10),
                _infoRow("Operación:", "Nueva contratación"),
                SizedBox(height: 10),
                _infoRow("Precio:", "\$20.00 MXN"),
              ],
            )
          ),
          const SizedBox(height: 40),
          PayPalButtonWidget(
            label: "Pagar con",
            onPressed: ()
            {
              context.read<SubscriptionBloc>().add(StartPayment());
            }
          ),
          const SizedBox(height: 20),
          _buildCancelButton(context),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 15, color: Colors.black54),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildCancelButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.cancel, color: Colors.black),
        label: const Text(
          "Cancelar",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE0E0E0),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }
}