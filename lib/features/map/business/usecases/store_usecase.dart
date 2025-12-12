/// Nombre de la clase            : StoreUsecase
/// Descripción de la clase       : Usecase para obtener la información de una tienda.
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

class StoreUsecase 
{
  MapRepository mapRepository;
  StoreUsecase(this.mapRepository);
  run(int storeId, String token) => mapRepository.getStore(storeId, token);
}