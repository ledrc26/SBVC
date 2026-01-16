import 'package:sbvc/features/subscription/data/repository/subscription_repository.dart';

class PayWithPaypalUsecase 
{
  SubscriptionRepository subscriptionRepository;
  PayWithPaypalUsecase(this.subscriptionRepository);

  run(String token) => subscriptionRepository.payWithPaypal(token);
}