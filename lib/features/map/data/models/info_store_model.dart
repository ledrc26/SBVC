/// Nombre de la clase            : InfoStoreModel
/// Descripción de la clase       : Modelo para representar la información de una tienda.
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

import 'package:sbvc/features/map/data/models/shipping_model.dart';
import 'package:sbvc/features/map/data/models/today_model.dart';

class InfoStoreModel 
{
  String? address;
  String? imageUrl;
  String? businessType;
  String? phone;
  bool? invoicing;
  List<TodayModel> weeklySchedule;
  List<String> paymentMethods;
  List<ShippingModel> shippingMethods;
  final int? confidenceLevel;
  final bool? canVote;

  InfoStoreModel({this.address, this.imageUrl, this.businessType, this.phone, this.invoicing, this.weeklySchedule = const [], this.paymentMethods = const [], this.shippingMethods = const [], this.confidenceLevel, this.canVote});

  factory InfoStoreModel.fromJson(Map<String, dynamic> json)
  {
    return InfoStoreModel(
      imageUrl: json['image'] as String?,
      address: json['tax_address'] as String?,
      businessType: json['business_type'] as String,
      phone: json['phone'] as String,
      invoicing: json['invoicing'] as bool,
      weeklySchedule: (json['weekly_schedule'] as List<dynamic>?)?.map((e) => TodayModel.fromJson(e)).toList() ??[],
      paymentMethods: json['payment_methods'] != null? List<String>.from(json['payment_methods'] as List<dynamic>):[],
      shippingMethods: (json['shipping_methods'] as List<dynamic>?)?.map((item) => ShippingModel.fromJson(item)).toList() ?? [],
      confidenceLevel: json['confidence_level'],
      canVote: json['can_vote'],
    );
  }
}