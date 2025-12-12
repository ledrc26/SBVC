/// Nombre de la clase            : ReviewStoreUsecase
/// Descripción de la clase       : Usecase para obtener las reseñas de una tienda.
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

class ReviewStoreUsecase 
{
  MapRepository mapRepository;
  ReviewStoreUsecase(this.mapRepository);
  get(int storeId, String token) => mapRepository.getReviewsStore(storeId, token);
  post(int storeId, String token, String comment, int rating) => mapRepository.postReviewStore(storeId, token, comment, rating);
  delete(int storeId, String token) => mapRepository.deleteReviewStore(storeId, token);
  update(int storeId, String token, String comment, int rating) => mapRepository.updateReviewStore(storeId, token, comment, rating);
}