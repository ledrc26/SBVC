import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/subscription/data/repository/subscription_repository.dart';
import 'package:sbvc/features/subscription/data/services/subscription_service.dart';

class SubscriptionImplementationRepository extends SubscriptionRepository
{
  SubscriptionService subscriptionService;
  SubscriptionImplementationRepository(this.subscriptionService);

  @override
  Future<Resource> getAccoutType(String token) 
  {
    return subscriptionService.getAccoutType(token);
  }
  
  @override
  Future payWithPaypal(String token) 
  {
    return subscriptionService.payWithPaypal(token);
  }
  
  @override
  Future confirmPayment(String orderId, String token) 
  {
    return subscriptionService.confirmPayment(orderId, token);
  }
  
}