/// Nombre de la clase            : RecoverPassBloc
/// Descripción de la clase       : BLoC encargado de la gestión de estado de la recuperación de contraseña. Maneja la interacción entre los eventos de la UI y los casos de uso de autenticación.
/// Fecha de creación             : 04/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 04/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/auth_exports.dart';
import 'package:sbvc/features/auth/business/events/recover_pass_event.dart';
import 'package:sbvc/features/auth/business/states/recover_pass_state.dart';

class RecoverPassBloc extends Bloc<RecoverPassEvent, RecoverPassState>
{
  AuthUsecases authUsecases;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  
  RecoverPassBloc(this.authUsecases): super(RecoverPassState())
  { 
    on<RecoverPassInitEvent> ((event, emit) 
    {
      formKey = GlobalKey<FormState>();
      emit(RecoverPassState().copyWith(formKey: formKey));
    });

    on<EmailChanged> ((event, emit) 
    {
      final emailValue = event.email.value.trim();
      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      String? error;
      if (emailValue.isEmpty) 
      {
        error = 'Ingresa el correo electrónico';
      } else if (!emailRegex.hasMatch(emailValue)) 
      {
        error = 'Ingresa un correo electrónico válido';
      } else if (emailValue.length > 100) 
      {
         error = 'El correo es demasiado largo';
      }
      emit(
        state.copyWith(
          email: BlocFormItem(
            value: emailValue, 
            error: error,
          ),
          formKey: formKey,
        ),
      );
    });

    
    on<FormSubmit>((event, emit) async
    {
      emit(
        state.copyWith(
          response: Loading(),
          formKey: formKey
        )
      );
      Resource response = await authUsecases.recoverPassUsecase.run(state.email.value);
      String? token;
      Resource responseFinal = response;
      if (response is Success) 
      {
       responseFinal = Success(listToString(response.data['message']));
       token = response.data['flow_token'];
      }
      emit(
        state.copyWith(
          response: responseFinal,
          token: token,
          formKey: formKey
        )
      );
    });
  }
}