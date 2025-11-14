/// Nombre de la clase            : injection
/// Descripción de la clase       : Configuración global de la inyección de dependencias utilizando GetIt e Injectable. Inicializa los servicios y repositorios de la aplicación.
/// Fecha de creación             : 11/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 11/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:sbvc/core/config/injection.config.dart';

final locator = GetIt.instance;

@InjectableInit() 
Future<void> configureDependencies() async =>  locator.init(); 