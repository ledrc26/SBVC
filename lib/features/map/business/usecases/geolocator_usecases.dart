/// Nombre de la clase            : GeolocatorUsecases
/// Descripción de la clase       : Contenedor de inyección de dependencias para los casos de uso del módulo de map. Agrupa la lógica de negocio para facilitarla a los BLoCs.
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

import 'package:sbvc/features/map/business/usecases/find_position_usecase.dart';

class GeolocatorUsecases 
{
  FindPositionUsecase findPositionUsecase;

  GeolocatorUsecases({required this.findPositionUsecase});
}