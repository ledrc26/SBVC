/// Nombre de la clase            : LoginBloc
/// Descripción de la clase       : BLoC encargado de la gestión de estado del Login. Maneja la interacción entre los eventos de la UI y los casos de uso de autenticación
/// Fecha de creación             : 06/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 06/11/2025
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
import 'package:sbvc/features/auth/business/events/login_event.dart';
import 'package:sbvc/features/auth/business/states/login_state.dart';
import 'package:sbvc/features/auth/business/usecases/auth_usecase.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState>
{
  final AuthUsecases _authUsecases;
  
  
  LoginBloc(this._authUsecases): super(const LoginState())
  { 
    on<LoginInitEvent> ((event, emit) async
    {
      final String? token = await _authUsecases.getUserSession.run();
      
      if (token != null)
      {
        emit(
          state.copyWith(
            response: Success<String>(token),
          )
        );
      }
    });

    on<EmailChanged>((event, emit) 
    {
      emit(
        state.copyWith(
          email: event.email
        ),
      );
    });

    on<PasswordChanged>((event, emit) 
    {
      emit(
        state.copyWith(
          password: event.password,
        )
      );
    });

    on<FormSubmit>((event, emit) async
    {
      emit(
        state.copyWith(
          response: Loading()
        )
      );
      
      final Resource response = await _authUsecases.login.run(
        state.email.value, 
        state.password.value
      );
      
      emit(
        state.copyWith(
          response: response,
        )
      );
    });

    on<SaveUserSession>((event, emit) async
    {
      await _authUsecases.saveUserSession.run(event.token);
    });
  }
}