/// Nombre de la clase            : MapUsecase
/// Descripción de la clase       : Contenedor de inyección de dependencias para los casos de uso del módulo de map. Agrupa la lógica de negocio para facilitarla a los BLoCs.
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

import 'package:sbvc/features/map/business/usecases/info_store_usecase.dart';
import 'package:sbvc/features/map/business/usecases/menu_store_usecase.dart';
import 'package:sbvc/features/map/business/usecases/payment_types_usecase.dart';
import 'package:sbvc/features/map/business/usecases/filter_usecase.dart';
import 'package:sbvc/features/map/business/usecases/promotion_usecase.dart';
import 'package:sbvc/features/map/business/usecases/promotions_store_usecase.dart';
import 'package:sbvc/features/map/business/usecases/review_store_usecase.dart';
import 'package:sbvc/features/map/business/usecases/store_usecase.dart';

class MapUsecase 
{
  PaymentTypesUsecase paymentTypesUsecase;
  FilterUsecase filterUsecase;
  StoreUsecase storeUsecase;
  InfoStoreUsecase infoStoreUsecase;
  MenuStoreUsecase menuStoreUsecase;
  PromotionsStoreUsecase promotionsStoreUsecase;
  ReviewStoreUsecase reviewStoreUsecase;
  PromotionUsecase promotionUsecase;
  MapUsecase({
    required this.paymentTypesUsecase,
    required this.filterUsecase,
    required this.storeUsecase,
    required this.infoStoreUsecase,
    required this.menuStoreUsecase,
    required this.promotionsStoreUsecase,
    required this.reviewStoreUsecase,
    required this.promotionUsecase
  });
}