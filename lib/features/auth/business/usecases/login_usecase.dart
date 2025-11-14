/// Nombre de la clase            : LoginUseCase
/// Descripción de la clase       : Caso de uso que encapsula la lógica de negocio para iniciar sesión. Delega la petición al repositorio correspondiente.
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
import 'package:sbvc/features/auth/data/repositories/auth_repository.dart';

class LoginUseCase 
{
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<Resource> run(String email, String password) 
  {
    return _repository.login(email, password);
  }
}