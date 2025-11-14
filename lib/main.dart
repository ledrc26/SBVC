/// Nombre de la clase            : main
/// Descripción de la clase       : Punto de entrada principal de la aplicación SBVC. Configura dependencias y lanza la App.
/// Fecha de creación             : 03/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 03/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';

void main() async 
{  
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget 
{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: blocProvider,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "SBVC", 
        color: AppColors.primary,
        theme: AppTheme.lightTheme, 
        initialRoute: AppRoutes.initialRoute,
        routes: AppRoutes.routes,
      ),
    );
  }
}