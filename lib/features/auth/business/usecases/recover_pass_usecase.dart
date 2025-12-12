/// Nombre de la clase            : RecoverPassUsecase
/// Descripción de la clase       : Caso de uso para la recuperación de contraseña.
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

import 'package:sbvc/features/auth/data/repositories/auth_repository.dart';

class RecoverPassUsecase 
{
  AuthRepository repository;
  RecoverPassUsecase(this.repository);
  run(String email) =>repository.recoverPass(email);

}