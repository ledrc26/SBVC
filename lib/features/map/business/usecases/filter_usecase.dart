/// Nombre de la clase            : FilterUsecase
/// Descripción de la clase       : Caso de uso para filtrar stores en el mapa según varios criterios como ubicación, calificación, tipo de negocio, facturación, horario de apertura y método de pago.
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
import 'package:sbvc/features/map/data/repositories/map_repository.dart';

class FilterUsecase 
{
  MapRepository mapRepository;
  FilterUsecase(this.mapRepository);
  run(
    LatLngBounds bounds, 
    String? searchTerm, 
    double grade, 
    String businessType, 
    bool billing, 
    bool openNow, 
    String? paymentMethod, 
    String token, 
    bool withPromotions,
  )
  {
    return mapRepository.searchStores(
      bounds, 
      searchTerm, 
      grade, 
      businessType, 
      billing, 
      openNow, 
      paymentMethod, 
      token, 
      withPromotions,
    );
  }
}