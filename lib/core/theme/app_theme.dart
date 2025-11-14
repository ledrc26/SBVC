/// Nombre de la clase            : AppTheme
/// Descripción de la clase       : Se guardaran los themas que ocupe la app.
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
import 'package:sbvc/core/core_exports.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: AppColors.primary,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.cursor,
        selectionHandleColor: AppColors.selectionHandle,
        selectionColor: AppColors.selectionBackground,
      ),
    );
  }
}