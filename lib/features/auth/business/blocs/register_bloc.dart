/// Nombre de la clase            : RegisterBloc
/// Descripción de la clase       : BLoC encargado de la gestión de estado del Registro. Maneja la interacción entre los eventos de la UI y los casos de uso de autenticación
/// Fecha de creación             : 07/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 07/11/2025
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
import 'package:sbvc/features/auth/business/events/register_event.dart';
import 'package:sbvc/features/auth/business/states/register_state.dart';
import 'package:sbvc/features/auth/business/usecases/auth_usecase.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState>
{
  
  AuthUsecases authUsecases;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final nameRegex = RegExp(r"^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$");
  final phoneRegex = RegExp(r'^[0-9]{10}$');
  
  RegisterBloc(this.authUsecases): super(RegisterState())
  { 
    on<RegisterInitEvent> ((event, emit) 
    {
      formKey = GlobalKey<FormState>();
      emit(RegisterState().copyWith(formKey: formKey));
    });

    on<NameChanged> ((event, emit) 
    {
      String value = event.name.value.trim(); 
      String? error;
      if (value.isEmpty) 
      {
        error = 'Ingresa tu nombre';
      } else if (value.length < 2) 
      {
        error = 'El nombre es muy corto';
      } else if (value.length > 50) 
      {
        error = 'El nombre es muy largo (máx 50)';
      } else if (!nameRegex.hasMatch(value)) 
      {
        error = 'El nombre no debe llevar números o símbolos';
      }
      emit(state.copyWith(name: BlocFormItem(value: event.name.value, error: error), formKey: formKey));
    });

    on<LastnameChanged> ((event, emit) 
    {
      String value = event.lastname.value.trim();
      String? error;

      if (value.isEmpty) 
      {
        error = 'Ingresa tus apellidos';
      } else if (value.length < 2) 
      {
        error = 'El apellido es muy corto';
      } else if (value.length > 50) 
      {
        error = 'El apellido es muy largo (máx 50)';
      } else if (!nameRegex.hasMatch(value)) 
      {
        error = 'El apellido no debe llevar números o símbolos';
      }

      emit(state.copyWith(lastname: BlocFormItem(value: event.lastname.value, error: error), formKey: formKey));
    });

    on<PhoneChanged> ((event, emit) 
    {
      String value = event.phone.value.trim();
      String? error;

      if (value.isEmpty)
      {
        error = 'Ingresa tu número de teléfono';
      } else if (!phoneRegex.hasMatch(value)) 
      {
        error = 'El teléfono debe ser de 10 dígitos';
      }

      emit(state.copyWith(phone: BlocFormItem(value: event.phone.value, error: error), formKey: formKey));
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
      } else if (emailValue.length > 100) {
         error = 'El correo es demasiado largo';
      }
      emit(state.copyWith(email: BlocFormItem(value: emailValue, error: error), formKey: formKey));
    });

    on<PasswordChanged>((event, emit) 
    {
      String value = event.password.value;
      String? error;

      if (value.isEmpty) 
      {
        error = 'Ingresa la contraseña';
      } else if (value.length < 8) 
      {
        error = 'Mínimo 8 caracteres';
      } else if (value.length > 30) 
      { 
        error = 'La contraseña es muy larga';
      } 

      emit(state.copyWith(password: BlocFormItem(value: value, error: error),formKey: formKey));
    });

    on<TermsChanged> ((event, emit) 
    {
      emit(state.copyWith(terms: BlocFormItem(value: event.terms.value, error:  !event.terms.value!? 'Debes aceptar los terminos y condicioes': null), formKey: formKey));
    });

    on<FormSubmit>((event, emit) async
    {
      emit(state.copyWith(response: Loading(), formKey: formKey));
      Resource response = await authUsecases.register.run(state.toUser());
      emit(state.copyWith(response: response, formKey: formKey));
    });

    on<FormResete>((event, emit) 
    {
      formKey = GlobalKey<FormState>();
      emit(RegisterState().copyWith(formKey: formKey, ));
    });
  }
}