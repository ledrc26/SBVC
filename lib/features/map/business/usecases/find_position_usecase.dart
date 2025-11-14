/// Nombre de la clase            : FindPositionUsecase
/// Descripción de la clase       : Caso de uso que encapsula la lógica de negocio para buscar la posicion del usuario. Delega la petición al repositorio correspondiente.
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

import 'package:sbvc/features/map/data/repositories/geolocator_repository.dart';

class FindPositionUsecase 
{
  GeolocatorRepository geolocatorRepository;

  FindPositionUsecase(this.geolocatorRepository);
  
  run() => geolocatorRepository.findPosition();
}