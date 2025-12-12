/// Nombre de la clase            : PromotionsStoreUsecase
/// Descripción de la clase       : Usecase para obtener las promociones de una tienda.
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

class PromotionsStoreUsecase 
{
  MapRepository mapRepository;
  PromotionsStoreUsecase(this.mapRepository);
  run(int storeId, String token) => mapRepository.getPromotionStore(storeId, token);
}