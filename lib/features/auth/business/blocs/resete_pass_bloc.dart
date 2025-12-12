/// Nombre de la clase            : ResetePassBloc
/// Descripción de la clase       : BLoC encargado de la gestión de estado del reseteo de contraseña. Maneja la interacción entre los eventos de la UI y los casos de uso de autenticación.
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

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/business/events/resete_pass_event.dart';
import 'package:sbvc/features/auth/business/states/resete_pass_state.dart';
import 'package:sbvc/features/auth/business/usecases/auth_usecase.dart';

class ResetePassBloc extends Bloc<ResetePassEvent, ResetePassState>
{
  AuthUsecases authUsecases;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  ResetePassBloc(this.authUsecases):super(ResetePassState())
  {
    on<ResetePassInitEvent>((event, emit) 
    {
      formKey = GlobalKey<FormState>();
      emit(ResetePassState().copyWith(
        formKey: formKey, 
      ));
    });

    on<CodeChanged>((event, emit) 
    {
      emit(
        state.copyWith(
          formKey: formKey,
          code: BlocFormItem(value: event.code.value, error: event.code.value != ''? null: 'Ingresa el codigo de verificacion')
        )
      );
    });

    on<PasswordChanged>((event, emit) 
    {
      String value = event.password.value;
      String? error;

      if (value.isEmpty) 
      {
        error = 'Ingresa la nueva contraseña contraseña';
      } else if (value.length < 8) 
      {
        error = 'Mínimo 8 caracteres';
      } else if (value.length > 30) 
      { 
        error = 'La contraseña es muy larga';
      } 

      emit(
        state.copyWith(
          password: BlocFormItem(value: value, error: error),
          formKey: formKey
        )
      );
    });

    on<ConfirmPasswordChanged>((event, emit) 
    {
      emit(
        state.copyWith(
          confirmPassword: BlocFormItem(value: event.confirmPassword.value, error: event.confirmPassword.value.isEmpty ? 'Confirma la contraseña': event.confirmPassword.value != state.password.value? 'Las contraseñas no coinciden': null),
          formKey: formKey
        )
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
      Resource response = await authUsecases.resetPassUsecases.run(
        event.token, 
        state.code.value, 
        state.password.value
      );
      emit(
        state.copyWith(
          response: response,
          formKey: formKey
        )
      );
    });
  }
}