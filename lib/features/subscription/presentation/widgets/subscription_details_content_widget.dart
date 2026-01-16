import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/widgets/app_card_widget.dart';
import 'package:sbvc/features/subscription/business/bloc/subscription_bloc.dart';
import 'package:sbvc/features/subscription/business/states/subscription_state.dart';

class SubscriptionDetailsContentWidget extends StatelessWidget {
  const SubscriptionDetailsContentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SubscriptionBloc, SubscriptionState>(builder: (context, state)
    {
      return SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Mi suscripcion",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold
                ),
              ),
              Text(
                "Infomacion de tu plan actual",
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
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.black.withAlpha(26),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.workspace_premium,
                            color: Colors.black,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Plan premium",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black
                              ),
                            ),
                            SizedBox(height: 2,),
                            Text(
                              '\$20.00 MXN',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.black54,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                    const SizedBox(height: 20),
                    Divider(color: Colors.grey[300]),
                    const SizedBox(height: 16),
                    _buildInfoRow(
                      icon: Icons.calendar_today,
                      label: 'Duración',
                      value: '30 días',
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 12),
                    
                    _buildInfoRow(
                      icon: Icons.event_available,
                      label: 'Fecha de vencimiento',
                      value: state.accountType.planEndDate.toString().split(' ')[0],
                      color: Colors.orange,
                    ),
                    
                    const SizedBox(height: 12),
                    _buildInfoRow(
                      icon: Icons.hourglass_bottom,
                      label: 'Días restantes',
                      value: '${state.accountType.daysRemaining} día${state.accountType.daysRemaining != 1 ? 's' : ''}',
                      color: (state.accountType.daysRemaining ?? 0) <= 7 ? Colors.orange : Colors.green,
                    ),
                    
                    const SizedBox(height: 20),
                    
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: (state.accountType.daysRemaining ?? 0) <= 7
                                ? Colors.orange.withAlpha(26)
                                : Colors.green.withAlpha(26),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: (state.accountType.daysRemaining ?? 0) <= 7
                                  ? Colors.orange
                                  : Colors.green,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon((state.accountType.daysRemaining ?? 0) <= 7
                                    ? Icons.warning_amber_rounded
                                    : Icons.check_circle,
                            color: (state.accountType.daysRemaining ?? 0) <= 7
                                    ? Colors.orange
                                    : Colors.green[700],
                            size: 28,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  (state.accountType.daysRemaining ?? 0) <= 7
                                          ? 'Próximo a vencer'
                                          : 'Plan activo',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: (state.accountType.daysRemaining ?? 0) <= 7
                                            ? Colors.orange[800]
                                            : Colors.green[800],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  (state.accountType.daysRemaining ?? 0) <= 7
                                          ? 'Considera renovar pronto'
                                          : 'Disfruta de todos los beneficios',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: (state.accountType.daysRemaining ?? 0) <= 7
                                            ? Colors.orange[700]
                                            : Colors.green[700],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              ),
              const SizedBox(height: 24),
              const Text(
                'Beneficios de tu plan',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              AppCardWidget(
                child: Column(
                  children: [
                    _buildBenefitItem('Acceso a los filtros avanzados'),
                    _buildBenefitItem('Soporte prioritario'),
                  ],
                ),
              ),
            ],
          ),
        )
      );
    });
  }

  Widget _buildBenefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withAlpha(26),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}