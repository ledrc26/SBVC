/// Nombre de la clase            : StoreEvent
/// Descripción de la clase       : Definición de eventos para el flujo de la tienda. Incluye carga de información, menú, promociones y reseñas.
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

abstract class StoreEvent 
{
}

class RestartStoreEvent extends StoreEvent 
{
  RestartStoreEvent();
}

class GetStoreEvent extends StoreEvent 
{
  final int storeId;
  GetStoreEvent({required this.storeId});
}

class GetInfoStoreEvent extends StoreEvent
{
  final int storeId;
  final double? userLat;
  final double? userLng;
  GetInfoStoreEvent({required this.storeId, this.userLat, this.userLng});
}

class GetMenuStoreEvent extends StoreEvent
{
  final int storeId;
  GetMenuStoreEvent({required this.storeId});
}

class GetPromotionStoreEvent extends StoreEvent
{
  final int storeId;
  GetPromotionStoreEvent({required this.storeId});
}

class GetReviewsStoreEvent extends StoreEvent
{
  final int storeId;
  GetReviewsStoreEvent({required this.storeId});
}

class SubmitReviewStore extends StoreEvent
{
  final int storeId;
  final String comment;
  final int rating;
  SubmitReviewStore({required this.storeId, required this.comment, required this.rating});
}

class DeleteReviewStore extends StoreEvent
{
  final int storeId;
  DeleteReviewStore({required this.storeId});
}

class UpdateReviewStore extends StoreEvent
{
  final int storeId;
  final String comment;
  final int rating;
  UpdateReviewStore({required this.storeId, required this.comment, required this.rating});
}

class VerifyStoreEvent extends StoreEvent {
  final int storeId;
  final bool exists;
  final double? userLat;
  final double? userLng;

  VerifyStoreEvent({
    required this.storeId, 
    required this.exists,
    this.userLat,
    this.userLng
  });
}

class ChangeDrawerPage extends StoreEvent
{
  final int pageIndex;
  ChangeDrawerPage({required this.pageIndex});
}
