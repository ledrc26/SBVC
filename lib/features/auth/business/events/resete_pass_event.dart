/// Nombre de la clase            : ResetePassEvent
/// Descripción de la clase       : Eventos para la gestión del reseteo de contraseña.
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

import 'package:sbvc/core/core_exports.dart';

abstract class ResetePassEvent 
{
}

class ResetePassInitEvent extends ResetePassEvent
{
}

class CodeChanged extends ResetePassEvent
{
  BlocFormItem code;
  CodeChanged({required this.code});
}

class PasswordChanged extends ResetePassEvent
{
  BlocFormItem password;
  PasswordChanged({required this.password});
}

class ConfirmPasswordChanged extends ResetePassEvent
{
  BlocFormItem confirmPassword;
  ConfirmPasswordChanged({required this.confirmPassword});
}

class FormSubmit extends ResetePassEvent
{
  String token;
  FormSubmit({required this.token});
}