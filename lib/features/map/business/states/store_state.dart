/// Nombre de la clase            : StoreState
/// Descripción de la clase       : Estado inmutable para el flujo de la stores. Almacena los valores de los campos (storeResource, infoStoreResource, menuStoreResource, promotionStoreResource, reviewsStoreResource, selectedIndex).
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

import 'package:equatable/equatable.dart';
import 'package:sbvc/core/core_exports.dart';

class StoreState extends Equatable
{
  final Resource? storeResource;
  final Resource? infoStoreResource;
  final Resource? menuStoreResource;
  final Resource? promotionStoreResource;
  final Resource? reviewsStoreResource;
  final int selectedIndex;
  
  const StoreState({
    this.storeResource, 
    this.infoStoreResource, 
    this.menuStoreResource, 
    this.promotionStoreResource, 
    this.reviewsStoreResource, 
    this.selectedIndex = 0
  });
  
  StoreState copyWith({
    Resource? storeResource, 
    Resource? infoStoreResource, 
    Resource? menuStoreResource, 
    Resource? promotionStoreResource, 
    Resource? reviewsStoreResource, 
    int? selectedIndex
  })
  {
    return StoreState(
      storeResource: storeResource,
      infoStoreResource: infoStoreResource,
      menuStoreResource: menuStoreResource,
      promotionStoreResource: promotionStoreResource,
      reviewsStoreResource: reviewsStoreResource,
      selectedIndex: selectedIndex ?? this.selectedIndex
    );
  }
  
  @override
  List<Object?> get props => [
    storeResource, 
    infoStoreResource, 
    menuStoreResource, 
    promotionStoreResource, 
    reviewsStoreResource, 
    selectedIndex
  ];


}