import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/subscription/data/models/account_model.dart';

class SubscriptionState extends Equatable
{
  final AccountModel accountType;
  final Resource? responsePayment;
  final StreamSubscription<Uri>? linkSubscription;
  final bool paymentDetected;
  const SubscriptionState({this.accountType = const AccountModel(), this.responsePayment, this.linkSubscription, this.paymentDetected = false});

  SubscriptionState copyWith({AccountModel? accountType, Resource? responsePayment, StreamSubscription<Uri>? linkSubscription, bool? paymentDetected})
  {
    return SubscriptionState(
      accountType: accountType ?? this.accountType,
      responsePayment: responsePayment,
      linkSubscription: linkSubscription ?? this.linkSubscription,
      paymentDetected: paymentDetected ?? this.paymentDetected,
    );
  }
  
  @override
  List<Object?> get props => [accountType, responsePayment, linkSubscription, paymentDetected];

}