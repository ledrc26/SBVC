/// Nombre de la clase            : AuthRepository
/// Descripción de la clase       : Contrato (Interfaz) que define las operaciones de autenticación disponibles. Incluye login, registro, gestión de sesión y recuperación de contraseña.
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

abstract class AuthRepository 
{
  Future<Resource> login(String email, String password);
  Future<Resource> register(UserModel user);
  Future<void> saveUserSession(String authResponse);
  Future<String?> getUserSession();
  Future<Resource> recoverPass(String email);
  Future<Resource> resetePass(
    String token, 
    String code, 
    String newPassword,
  );
}