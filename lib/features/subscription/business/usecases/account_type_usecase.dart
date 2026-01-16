import 'package:sbvc/features/subscription/data/repository/subscription_repository.dart';

class AccountTypeUsecase 
{
  SubscriptionRepository subscriptionRepository;
  AccountTypeUsecase(this.subscriptionRepository);

  run(String token) => subscriptionRepository.getAccoutType(token);
}