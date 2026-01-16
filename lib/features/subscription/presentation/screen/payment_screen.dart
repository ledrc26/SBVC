import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/bloc/user_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/core/events/user_event.dart';
import 'package:sbvc/features/subscription/business/bloc/subscription_bloc.dart';
import 'package:sbvc/features/subscription/business/events/subscription_event.dart';
import 'package:sbvc/features/subscription/business/states/subscription_state.dart';
import 'package:sbvc/features/subscription/presentation/widgets/payment_content_widget.dart';
import 'package:sbvc/main.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> with WidgetsBindingObserver{
  late final SubscriptionBloc _subscriptionBloc;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this); 
    _subscriptionBloc = context.read<SubscriptionBloc>();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this); 
    _subscriptionBloc.add(CloseLinkSubscription());
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) 
  {
    if (state == AppLifecycleState.resumed) 
    {
      _checkWindow();
    }
  }

  Future<void> _checkWindow() async {
    if (context.read<SubscriptionBloc>().state.responsePayment is Loading)
    {
      await Future.delayed(const Duration(milliseconds: 1500));
      if (mounted && !context.read<SubscriptionBloc>().state.paymentDetected) {
        context.read<SubscriptionBloc>().add(ResponsePaymentChange(Error("Operación cancelada: Cerraste la ventana.")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Confirmar Pago',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: BlocListener<SubscriptionBloc, SubscriptionState>(
        listener: (context, state) async
        {
          Resource? response = state.responsePayment;
          if (response is Success && state.paymentDetected) 
          {
            await showSuccessAlertWidget(context: context, message: response.data);
            if (context.mounted)
            {
              Navigator.pop(context);
            }
          } else if (response is Error) 
          {
            showErrorAlertWidget(context: context, message: response.message);  
          } else if(response is Unauthorized)
          {
            await showErrorAlertWidget(
              context: context,
              message: response.message,
            );
            if (context.mounted) {
              context.read<UserBloc>().add(Logout());
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => MyApp()),
                (route) => false,
              );
            }
          }
        },
        child: BlocBuilder<SubscriptionBloc, SubscriptionState>(
          builder: (context, state) {
            Resource? response = state.responsePayment;
            if (response is Loading) {
              return Center(child: CircularProgressIndicator());
            } else {
              return PaymentContentWidget();
            }
          },
        ),
      ),
    );
  }
}
