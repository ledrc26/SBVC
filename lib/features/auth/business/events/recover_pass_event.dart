/// Nombre de la clase            : RecoverPassEvent
/// Descripción de la clase       : Eventos para la gestión de la recuperación de contraseña.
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

abstract class RecoverPassEvent 
{
}

class RecoverPassInitEvent extends RecoverPassEvent
{

}

class EmailChanged extends RecoverPassEvent
{
  BlocFormItem email;
  EmailChanged({required this.email});
}

class FormSubmit extends RecoverPassEvent
{

}
