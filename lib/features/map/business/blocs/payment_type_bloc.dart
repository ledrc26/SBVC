/// Nombre de la clase            : PaymentTypeBloc
/// Descripción de la clase       : Bloc para gestionar los tipos de pago. Maneja el evento PaymentTypeInitEvent para cargar los tipos de pago disponibles y actualizar el estado con la respuesta.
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

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/business/usecases/auth_usecase.dart';
import 'package:sbvc/features/map/business/events/payment_type_event.dart';
import 'package:sbvc/features/map/business/states/payment_type_state.dart';
import 'package:sbvc/features/map/business/usecases/map_usecase.dart';
import 'package:sbvc/features/map/data/models/payment_type_model.dart';

class PaymentTypeBloc extends Bloc<PaymentTypeEvent, PaymentTypeState>
{
  AuthUsecases authUsecases;
  MapUsecase mapUsecase;
  PaymentTypeBloc(this.mapUsecase, this.authUsecases):super(PaymentTypeState())
  {
    on<PaymentTypeInitEvent>((event, emit) async
    {
      emit(
        state.copyWith(
          response: Loading()
        )
      );
      String token = await authUsecases.getUserSession.run();
      Resource response = await mapUsecase.paymentTypesUsecase.run(token);
      if (response is Success) 
      {
        final data = response.data;
        print('payment_type bloc: $data');
        final List<PaymentTypeModel> paymentTypes = (data['payment_types'] as List).map((item) => PaymentTypeModel.fromJson(item as Map<String, dynamic>)).toList();
        final String typeAccount = data['account_type'];
        emit(
          state.copyWith(
            response: response,
            paymentTypes: paymentTypes,
            typeAccount: typeAccount
          )
        );
      } else
      {
        emit(
          state.copyWith(
            response: response
          )
        );
      }
    });
  }
}