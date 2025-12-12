/// Nombre de la clase            : InfoStoreUsecase
/// Descripción de la clase       : Usecase para obtener información de una tienda.
/// Fecha de creación             : 01/12/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 01/12/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:sbvc/features/map/data/repositories/map_repository.dart';

class InfoStoreUsecase 
{
  MapRepository mapRepository;
  InfoStoreUsecase(this.mapRepository);
  run(int storeId, String token, {double? lat, double? lng}) => mapRepository.getStoreDetails(storeId, token, lat: lat, lng: lng);
  verify(int storeId, bool exists, String token) => mapRepository.verifyStore(storeId, exists, token);
}