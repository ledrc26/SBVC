/// Nombre de la clase            : LoginEvent
/// Descripción de la clase       : Definición de eventos para el flujo de Login. Incluye inicialización, cambios en inputs (email/pass), guardado de sesión y envío de formulario.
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

import 'package:sbvc/core/core_exports.dart';

abstract class LoginEvent 
{
}

class LoginInitEvent extends LoginEvent
{
  LoginInitEvent();
}

class EmailChanged extends LoginEvent
{
  final BlocFormItem email;
  
  EmailChanged({required this.email});
}

class PasswordChanged extends LoginEvent
{
  final BlocFormItem password;
  
  PasswordChanged({required this.password});
}

class SaveUserSession extends LoginEvent
{
  final String token;
  
  SaveUserSession({required this.token});
}

class FormSubmit extends LoginEvent
{
  FormSubmit();
}