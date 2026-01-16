import 'package:sbvc/core/core_exports.dart';

abstract class SubscriptionEvent {}

class SubscriptionInitEvent extends SubscriptionEvent
{
  SubscriptionInitEvent();
}

class AccountTypeChange extends SubscriptionEvent
{
  final int accountType;
  AccountTypeChange(this.accountType);
}

class StartPayment extends SubscriptionEvent
{
  
}

class ConfirmPayment extends SubscriptionEvent
{
  final String orderId;
  ConfirmPayment(this.orderId);
}

class ResponsePaymentChange extends SubscriptionEvent
{
  final Resource responsePayment;
  ResponsePaymentChange(this.responsePayment);
}

class PaymentDetectedChange extends SubscriptionEvent
{
  final bool paymentDetected;
  PaymentDetectedChange(this.paymentDetected);
}

class CloseLinkSubscription extends SubscriptionEvent
{
  
}