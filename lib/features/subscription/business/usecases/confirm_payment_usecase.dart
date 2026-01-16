import 'package:sbvc/features/subscription/data/repository/subscription_repository.dart';

class ConfirmPaymentUsecase 
{
  final SubscriptionRepository repository;

  ConfirmPaymentUsecase(this.repository);

  Future run(String orderId, String token) =>repository.confirmPayment(orderId, token);
}