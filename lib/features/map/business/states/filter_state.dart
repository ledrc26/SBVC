/// Nombre de la clase            : FilterState
/// Descripción de la clase       : Estado del filtro de tiendas en el mapa.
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

import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/map/data/models/store_model.dart';

class FilterState extends Equatable
{
  final String? type;
  final double? grade;
  final String? typeOfBusiness;
  final bool? onlyOpen;
  final bool? billing;
  final String? paymentMetod;
  final String search;
  final Completer<GoogleMapController>? controller;
  final List<StoreModel> stores; 
  final LatLngBounds? bounds;
  final bool isActiveButton;
  final String ?userName;
  final List<String>? idPromotions;
  final Resource? response;
   
  const FilterState({this.type, this.grade, this.typeOfBusiness, this.onlyOpen, this.billing, this.paymentMetod, this.search = '', this.controller, this.stores = const [], this.bounds, this.isActiveButton = true, this.userName, this.idPromotions, this.response});

  FilterState copyWith({String? type, double? grade, String? typeOfBusiness, bool? onlyOpen, bool? billing, String? paymentMetod, String? search, Completer<GoogleMapController>? controller, List<StoreModel>? stores, LatLngBounds? bounds, bool? isActiveButton, String? userName, List<String>?  idPromotions, Resource? response})
  {
    return FilterState(
      type: type ?? this.type,
      grade: grade ?? this.grade, 
      typeOfBusiness: typeOfBusiness ?? this.typeOfBusiness, 
      onlyOpen: onlyOpen ?? this.onlyOpen, 
      billing: billing ?? this.billing, 
      paymentMetod: paymentMetod ?? this.paymentMetod,
      search: search ?? this.search,
      controller: controller ?? this.controller,
      stores: stores ?? this.stores,
      bounds: bounds ?? this.bounds,
      isActiveButton: isActiveButton ?? this.isActiveButton,
      userName: userName ?? this.userName,
      idPromotions: idPromotions ?? this.idPromotions,
      response: response
    );
  }

  @override
  List<Object?> get props => [
    grade, 
    typeOfBusiness, 
    onlyOpen, 
    billing, 
    paymentMetod, 
    search, 
    controller, 
    stores, 
    bounds, 
    isActiveButton, 
    userName, 
    idPromotions
  ];


  
}