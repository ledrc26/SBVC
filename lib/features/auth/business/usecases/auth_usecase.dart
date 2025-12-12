/// Nombre de la clase            : AuthUsecases
/// Descripción de la clase       : Contenedor de inyección de dependencias para los casos de uso del módulo de autenticación. Agrupa la lógica de negocio para facilitarla a los BLoCs.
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
import 'package:sbvc/features/auth/business/usecases/login_usecase.dart';
import 'package:sbvc/features/auth/business/usecases/recover_pass_usecase.dart';
import 'package:sbvc/features/auth/business/usecases/register_usecase.dart';
import 'package:sbvc/features/auth/business/usecases/reset_pass_usecase.dart';

class AuthUsecases 
{
  final LoginUseCase login;
  final RegisterUsecase register;
  final SaveUserSessionUsecase saveUserSession;
  final GetUserSessionUsecase getUserSession;
  final RecoverPassUsecase recoverPassUsecase;
  final ResetPassUsecases resetPassUsecases;

  AuthUsecases({
    required this.login, 
    required this.register, 
    required this.saveUserSession, 
    required this.getUserSession, 
    required this.recoverPassUsecase,
    required this.resetPassUsecases,
  });
}