/// Nombre de la clase            : MapState
/// Descripción de la clase       : Estado inmutable para el flujo del mapa. Almacena los valores de los campos (contoller, position, location, isLocationEnable, initialCharge, withPromotions) y la respuesta del GPS.
/// Fecha de creación             : 12/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 12/11/2025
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
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapState extends Equatable
{
  final Completer<GoogleMapController>? controller;
  final Position? position;
  final LatLng? location;
  final bool isLocationEnabled;
  final bool initialCharge;
  final bool withPromotions;

  const MapState({
    this.position, 
    this.controller, 
    this.location, 
    this.isLocationEnabled = false, 
    this.initialCharge = false, 
    this.withPromotions = true
  });

  MapState copyWith({
    Position? position, 
    Completer<GoogleMapController>? controller, 
    LatLng? location, 
    bool? isLocationEnabled, 
    bool? initialCharge, 
    bool? withPromotions
  })
  {
    return MapState(
      position: position ?? this.position,
      controller: controller?? this.controller,
      location: location ?? this.location,
      isLocationEnabled: isLocationEnabled ?? this.isLocationEnabled,
      initialCharge: initialCharge ?? this.initialCharge,
      withPromotions: withPromotions ?? this.withPromotions
    );
  }

  @override
  List<Object?> get props => [
    position, 
    location, 
    controller, 
    isLocationEnabled, 
    initialCharge, 
    withPromotions
  ];
}