/// Nombre de la clase            : AppRoutes
/// Descripción de la clase       : Administrador central de rutas de la aplicación. Mapea los strings de navegación a los Widgets correspondientes.
/// Fecha de creación             : 04/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 04/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        : 08/12/2025
/// Folio de mantenimiento        : 0009
/// Tipo de mantenimiento         : Corrección
/// Descripción del mantenimiento : Se corrigieron las rutas de navegación para asegurar que todas las pantallas estén correctamente mapeadas y accesibles desde la aplicación.
/// Responsable                   : Eduardo de Rosas Carlos
/// Revisor                       : Josué Sánchez Domínguez

import 'package:flutter/material.dart';
import 'package:sbvc/features/auth/auth_exports.dart';
import 'package:sbvc/features/home/home_export.dart';
import 'package:sbvc/features/map/presentation/screen/review_update_screen.dart';
import 'package:sbvc/features/profile/presentation/screens/profile_info_screen.dart';
import 'package:sbvc/features/subscription/presentation/screen/payment_screen.dart';

class AppRoutes 
{
  static const String login = '/login';
  static const String register = '/register';
  static const String recoverPass = '/recover-password';
  static const String resetePass = '/resete-password';
  static const String terms = '/terms';
  static const String home = '/home';
  static const String payment = '/payment';
  static const String reviewUpdate = '/review/update';
  static const String viewProfile = '/view/profile';

  static const String initialRoute = login;
  static Map<String, WidgetBuilder> get routes 
  {
    return 
    {
      login: (context) => const LoginScreen(),
      register: (context) => const RegisterScreen(),
      recoverPass: (context) => const RecoverPassScreen(),
      terms: (context) => const TermsScreen(),
      home: (context) => const HomeScreen(),
      payment: (BuildContext context) => PaymentScreen(),
      reviewUpdate: (BuildContext context) => ReviewUpdateScreen(),
      resetePass: (BuildContext context) => ResetePassScreen(),
      viewProfile: (BuildContext context) => ProfileInfoScreen()
    };
  }
}