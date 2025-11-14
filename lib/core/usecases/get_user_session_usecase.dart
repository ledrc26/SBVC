/// Nombre de la clase            : GetUserSessionUsecase
/// Descripción de la clase       : Caso de uso encargado de recuperar el token de sesión almacenado. Retorna null si no existe sesión activa.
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

import 'package:sbvc/features/auth/auth_exports.dart';

class GetUserSessionUsecase 
{
  AuthRepository authRepository;
  GetUserSessionUsecase(this.authRepository);
  Future<String?> run()
  {
    return authRepository.getUserSession();
  }
}