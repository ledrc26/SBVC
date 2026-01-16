import 'package:sbvc/core/core_exports.dart';

abstract class SubscriptionRepository 
{
  Future<Resource> getAccoutType(String token);
  Future payWithPaypal(String token);
  Future confirmPayment(String orderId, String token);
}