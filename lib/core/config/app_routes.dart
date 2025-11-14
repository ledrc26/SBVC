/// Nombre de la clase            : AppRoutes
/// Descripción de la clase       : Administrador central de rutas de la aplicación. Mapea los strings de navegación a los Widgets correspondientes.
/// Fecha de creación             : 04/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 04/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:flutter/material.dart';
import 'package:sbvc/features/auth/auth_exports.dart';

class AppRoutes 
{
  static const String login = '/login';
  static const String register = '/register';
  static const String terms = '/terms';
  static const String home = '/home';

  static const String initialRoute = login;

  static Map<String, WidgetBuilder> get routes 
  {
    return 
    {
      login: (context) => const LoginScreen(),
      register: (context) => const RegisterScreen(),
      terms: (context) => const TermsScreen(),
      home: (context) => const HomeScreen(),
    };
  }
}