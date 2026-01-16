import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/features/subscription/business/bloc/subscription_bloc.dart';
import 'package:sbvc/features/subscription/business/events/subscription_event.dart';
import 'package:sbvc/features/subscription/business/states/subscription_state.dart';
import 'package:sbvc/features/subscription/presentation/widgets/subscription_details_content_widget.dart';
import 'package:sbvc/features/subscription/presentation/widgets/subscription_plans_content_widget.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  

  @override
  Widget build(BuildContext context) {
    context.read<SubscriptionBloc>().add(SubscriptionInitEvent());
    return Scaffold(
      body: BlocBuilder<SubscriptionBloc, SubscriptionState>(
        builder: (context, state) {
          if(state.accountType.type == null)
          {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }else if(state.accountType.type == 'basic') {
            return const SubscriptionPlansContentWidget();
          }else {
            return SubscriptionDetailsContentWidget();
          }
        },
      ),
    );
  }
}
