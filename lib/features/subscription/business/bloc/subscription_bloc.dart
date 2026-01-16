import 'package:app_links/app_links.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/auth_exports.dart';
import 'package:sbvc/features/subscription/business/events/subscription_event.dart';
import 'package:sbvc/features/subscription/business/states/subscription_state.dart';
import 'package:sbvc/features/subscription/business/usecases/subscription_usecase.dart';
import 'package:sbvc/features/subscription/data/models/account_model.dart';
import 'package:url_launcher/url_launcher.dart';

class SubscriptionBloc extends Bloc<SubscriptionEvent, SubscriptionState>
{
  AuthUsecases authUsecases;
  SubscriptionUsecase subscriptionUsecase;
  SubscriptionBloc(this.authUsecases, this.subscriptionUsecase):super(SubscriptionState())
  {
    on<SubscriptionInitEvent>((event, emit) async
    {
      String token = await authUsecases.getUserSession.run();
      final response = await subscriptionUsecase.accountTypeUsecase.run(token);
      if (response is Success) 
      {
        emit(
          state.copyWith(
            accountType: response.data,
            paymentDetected: false  
          )
        );
        if(state.accountType.type == 'basic')
        {
          AppLinks appLinks = AppLinks();
          emit(
            state.copyWith(
              linkSubscription: appLinks.uriLinkStream.listen((uri) {
                if (uri.scheme == 'sbvc') 
                {
                  add(PaymentDetectedChange(true));
                  closeInAppWebView(); 
                  if (uri.path.contains('capture')) 
                  {
                    final String? orderId = uri.queryParameters['order_id'];
                    if (orderId != null) 
                    {
                      add(ConfirmPayment(orderId));
                    }
                  } else if (uri.path.contains('cancel')) 
                  {
                    add(ResponsePaymentChange(Error('Operación cancelada')));
                  }
                }
              })
            )
          ); 
        }
      }
      
    });

    on<StartPayment>((event, emit) async
    {
      emit(
        state.copyWith(
          paymentDetected: false,
          responsePayment: Loading()
        )
      );
      String token = await authUsecases.getUserSession.run();
      final response = subscriptionUsecase.payWithPaypalUsecase.run(token);
      if (response is Error)
      {
        emit(
          state.copyWith(
            responsePayment: response
          )
        );
      }else if(response is Unauthorized)
      {
        emit(
          state.copyWith(
            responsePayment: response
          )
        );
      }
    });

    on<ConfirmPayment>((event, emit) async
    {
      String token = await authUsecases.getUserSession.run();
      emit(
        state.copyWith(
          responsePayment: Loading()
        )
      );
      final response = await subscriptionUsecase.confirmPaymentUsecase.run(event.orderId, token);
      if (response is Resource)
      {
        Resource res = response;
        if (res is Success) 
        {
          emit(
            state.copyWith(
              accountType: AccountModel.fromJson(res.data),
              responsePayment: Success('Pago confirmado')
            )
          );
        } else
        {
          emit(
            state.copyWith(
              responsePayment: res
            )
          );
        }
      }
    });

    on<ResponsePaymentChange>((event, emit) 
    {
      emit(
        state.copyWith(
          responsePayment: event.responsePayment
        )
      );
    });

    on<PaymentDetectedChange>((event, emit) 
    {
      emit(
        state.copyWith(
          paymentDetected: event.paymentDetected
        )
      );
    });

    on<CloseLinkSubscription>((event, emit) 
    {
      state.linkSubscription?.cancel();
    });
  }
}