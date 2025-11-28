/// Nombre de la clase            : MapRepository
/// Descripción de la clase       : Repositorio de mapas. Encargado de gestionar las operaciones de datos relacionadas con el mapa.
/// Fecha de creación             : 17/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 17/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sbvc/core/core_exports.dart';

abstract class MapRepository 
{
  Future<Resource> loadPaymentTypes(String token);
  Future<Resource> searchStores(
    LatLngBounds bounds, 
    String? searchTerm, 
    double grade, 
    String businessType, 
    bool billing, 
    bool openNow, 
    String? paymentMethod, 
    String token, 
    bool withPromotions,
  );
  Future<Resource> getStore(int storeId, String token);
  Future<Resource> getStoreDetails(
    int storeId, 
    String token, 
    {double? lat, double? lng}
  );
  Future<Resource> getMenuStore(int storeId, String token);
  Future<Resource> getPromotionStore(int storeId, String token);
  Future<Resource> getReviewsStore(int storeId, String token);
  Future<Resource> postReviewStore(
    int storeId, 
    String token, 
    String comment, 
    int rating,
  );
  Future<Resource> deleteReviewStore(int storeId, String token);
  Future<Resource> updateReviewStore(
    int storeId, 
    String token, 
    String comment, 
    int rating
  );
  Future<Resource> verifyStore(
    int storeId, 
    bool exists, 
    String token
  );
  Future<void> savePromotions(int idPromotion, String nameUser);
  Future<List<String>> readPromotions(String nameUser);
}