/// Nombre de la clase            : AuthImplementationRepository
/// Descripción de la clase       : Implementación concreta del repositorio de autenticación. Coordina las llamadas entre la fuente de datos remota (AuthService) y local (SharefPref).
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
import 'package:sbvc/features/auth/data/services/auth_service.dart';

class AuthImplementationRepository implements AuthRepository
{
  final AuthService _authService;
  final SharedPrefConecction _sharedPref;

  AuthImplementationRepository(this._authService, this._sharedPref);

  @override
  Future<Resource> login(String email, String password) 
  {
    return _authService.login(email, password);
  }

  @override
  Future<Resource> register(UserModel user) 
  {
    return _authService.register(user);
  }
  
  @override
  Future<String?> getUserSession() async
  {
    return await _sharedPref.read('user'); 
  }
  
  @override
  Future<void> saveUserSession(String token) async
  {
    await _sharedPref.save('user', token);
  }

 @override
  Future<Resource> recoverPass(String email) 
  {
    return _authService.recoverPass(email);
  }
  
  @override
  Future<Resource> resetePass(
    String token, 
    String code, 
    String newPassword,
  ) 
  {
    return _authService.resetPass(
      token, 
      code, 
      newPassword
    );
  } 
}