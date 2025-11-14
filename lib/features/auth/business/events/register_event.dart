/// Nombre de la clase            : RegisterEvent
/// Descripción de la clase       : Definición de eventos para el flujo de Registro. Incluye inicialización, cambios en inputs (nombre, apellido, teléfono, email, password), guardado de sesión y envío de formulario.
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

import 'package:sbvc/core/core_exports.dart';

abstract class RegisterEvent 
{
}

class RegisterInitEvent extends RegisterEvent
{
}

class NameChanged extends RegisterEvent
{
  final BlocFormItem name;
  NameChanged({required this.name});
}

class LastnameChanged extends RegisterEvent
{
  final BlocFormItem lastname;
  LastnameChanged({required this.lastname});
}

class PhoneChanged extends RegisterEvent
{
  final BlocFormItem phone;
  PhoneChanged({required this.phone});
}

class EmailChanged extends RegisterEvent
{
  final BlocFormItem email;
  EmailChanged({required this.email});
}

class PasswordChanged extends RegisterEvent
{
  final BlocFormItem password;
  PasswordChanged({required this.password});
}

class TermsChanged extends RegisterEvent
{
  final BlocFormItem terms;
  TermsChanged({required this.terms});
}

class FormSubmit extends RegisterEvent
{
}

class FormResete extends RegisterEvent
{
}