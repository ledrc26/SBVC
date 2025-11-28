/// Nombre de la clase            : MapImplementationRepository
/// Descripción de la clase       : Implementación del repositorio de mapas. Encargado de gestionar las operaciones de datos relacionadas con el mapa.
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
import 'package:sbvc/features/map/data/repositories/map_repository.dart';
import 'package:sbvc/features/map/data/services/map_service.dart';

class MapImplementationRepository extends MapRepository
{
  MapService mapService;
  SharedPrefConecction sharefPref;
  MapImplementationRepository(this.mapService, this.sharefPref);

  @override
  Future<Resource> loadPaymentTypes(String token) 
  {
    return mapService.loadPaymentTypes(token);
  }

  @override
  Future<Resource> searchStores(
    LatLngBounds bounds, 
    String? searchTerm, 
    double grade, 
    String businessType, 
    bool billing, 
    bool openNow, 
    String? paymentMethod, 
    String token, 
    bool withPromotions
  ) 
  {
    return mapService.searchStores(
      bounds, 
      searchTerm, 
      grade, 
      businessType, 
      billing, 
      openNow, 
      paymentMethod, 
      token, 
      withPromotions
    );
  }
  
  @override
  Future<Resource> getStore(int storeId, String token) 
  {
    return mapService.getStore(storeId, token);
  }
  
  @override
  Future<Resource> getStoreDetails(
    int storeId, 
    String token, 
    {double? lat, double? lng}
  ) 
  {
    return mapService.getStoreDetails(
      storeId, 
      token, 
      lat: lat, 
      lng: lng
    );
  }
  
  @override
  Future<Resource> getMenuStore(int storeId, String token) 
  {
    return mapService.getMenuStore(storeId, token);
  }
  
  @override
  Future<Resource> getPromotionStore(int storeId, String token) 
  {
    return mapService.getPromotionStore(storeId, token);
  }
  
  @override
  Future<Resource> getReviewsStore(int storeId, String token) 
  {
    return mapService.getReviewsStore(storeId, token);
  }
  
  @override
  Future<Resource> postReviewStore(
    int storeId, 
    String token, 
    String comment, 
    int rating
  ) 
  {
    return mapService.submitReviewStore(
      storeId, 
      comment, 
      rating, 
      token
    );
  }
  
  @override
  Future<Resource> deleteReviewStore(int storeId, String token) 
  {
    return mapService.deleteReviewStore(storeId, token);
  }
  
  @override
  Future<Resource> updateReviewStore(
    int storeId, 
    String token, 
    String comment, 
    int rating
  ) 
  {
    return mapService.updateReviewStore(
      storeId, 
      comment, 
      rating, 
      token
    );
  }
  
  @override
  Future<Resource> verifyStore(
    int storeId, 
    bool exists, 
    String token
  ) 
  {
    return mapService.verifyStore(
      storeId, 
      exists, 
      token
    );
  }
  
  @override
  Future<void> savePromotions(int idPromotion, String nameUser) async
  {
    await sharefPref.saveIdToList("Promotions-$nameUser", idPromotion.toString());
  }
  
  @override
  Future<List<String>> readPromotions(String nameUser) async
  {
    return sharefPref.readAllIds("Promotions-$nameUser");
  }

}