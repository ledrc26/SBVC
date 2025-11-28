/// Nombre de la clase            : StoreModel
/// Descripción de la clase       : Modelo de datos para representar una store en el mapa.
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

import 'package:sbvc/features/map/data/models/promotion_store_model.dart';
import 'package:sbvc/features/map/data/models/today_model.dart';

class StoreModel
{
  int? id;
  String? name;
  String? rating;
  bool? isOpen;
  TodayModel? todayModel;
  double? lat;
  double? lng;
  List<PromotionStoreModel>? promotionStoreModel;

  StoreModel({
    this.id, 
    this.name, 
    this.rating, 
    this.isOpen, 
    this.todayModel, 
    this.lat, 
    this.lng, 
    this.promotionStoreModel
  });

  factory StoreModel.fromJson(Map<String, dynamic> json)
  {
    return StoreModel(
      id: json['id'] as int, 
      name: json['name'] as String,
      rating: json['rating']?.toString(),
      isOpen: json['isOpen'] as bool,
      todayModel: json["today_schedule"] != null 
          ? TodayModel.fromJson(json["today_schedule"] as Map<String, dynamic>) 
          : null,
      lat: json['latitude'] as double?,
      lng: json['longitude'] as double?,
      promotionStoreModel: json['promotions'] != null 
          ? (json['promotions'] as List).map((e) => PromotionStoreModel.fromJson(e)).toList() 
          : null,
    );
  }

}