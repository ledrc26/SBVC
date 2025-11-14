
/// Nombre de la clase            : RegisterUsecase
/// Descripción de la clase       : Caso de uso que encapsula la lógica de negocio para registrar un usuario. Delega la petición al repositorio correspondiente.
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
import 'package:sbvc/features/auth/data/repositories/auth_repository.dart';

class RegisterUsecase 
{
  AuthRepository authRepository;

  RegisterUsecase(this.authRepository);

  Future<Resource> run(UserModel user)
  {
    return authRepository.register(user);
  }
}