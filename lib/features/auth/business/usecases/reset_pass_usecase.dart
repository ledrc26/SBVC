/// Nombre de la clase            : ResetPassUsecases
/// Descripción de la clase       : Caso de uso para el reseteo de contraseña.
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

class ResetPassUsecases 
{
  AuthRepository repository;
  ResetPassUsecases(this.repository);
  run(
    String token, 
    String code, 
    String newPassword,
  ) =>repository.resetePass(
    token, 
    code, 
    newPassword,
  );
}