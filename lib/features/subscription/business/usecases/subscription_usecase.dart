import 'package:sbvc/features/subscription/business/usecases/account_type_usecase.dart';
import 'package:sbvc/features/subscription/business/usecases/confirm_payment_usecase.dart';
import 'package:sbvc/features/subscription/business/usecases/pay_with_paypal_usecase.dart';

class SubscriptionUsecase 
{
  AccountTypeUsecase accountTypeUsecase;
  PayWithPaypalUsecase payWithPaypalUsecase;
  ConfirmPaymentUsecase confirmPaymentUsecase;
  SubscriptionUsecase({required this.accountTypeUsecase, required this.payWithPaypalUsecase, required this.confirmPaymentUsecase});
  
}