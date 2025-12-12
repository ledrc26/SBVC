/// Nombre de la clase            : PaymentTypeState
/// Descripción de la clase       : Estado para gestionar los tipos de pago.
/// Fecha de creación             : 01/12/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 01/12/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:equatable/equatable.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/map/data/models/payment_type_model.dart';

class PaymentTypeState extends Equatable
{
  final String? typeAccount;
  final List<PaymentTypeModel>? paymentTypes;
  final Resource? response;
  const PaymentTypeState({this.response, this.paymentTypes, this.typeAccount});

  PaymentTypeState copyWith({Resource? response, String? typeAccount, List<PaymentTypeModel>? paymentTypes})
  {
    return PaymentTypeState(
      response: response,
      typeAccount: typeAccount ?? this.typeAccount,
      paymentTypes: paymentTypes ?? this.paymentTypes
    );
  }

  @override
  List<Object?> get props => [response, typeAccount, paymentTypes];

}