/// Nombre de la clase            : MapEvent
/// Descripción de la clase       : Definición de eventos para el flujo del mapa. Incluye inicialización, cambios en inputs, guardado de la ubicacion.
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

import 'package:google_maps_flutter/google_maps_flutter.dart';

abstract class MapEvent 
{
}

class MapInitEvent extends MapEvent
{
}

class FindPosition extends MapEvent
{
}

class ChangeMapCameraPosition extends MapEvent
{
  final double lat;
  final double lng;
  ChangeMapCameraPosition({required this.lat, required this.lng});
}

class StartFollowingUser extends MapEvent {}
class OnUserLocationUpdate extends MapEvent 
{
  final LatLng location;
  OnUserLocationUpdate(this.location);
}


class CenterOnUserEvent extends MapEvent {}
class UpdateLocationStatusEvent extends MapEvent {
  final bool isEnabled;
  UpdateLocationStatusEvent(this.isEnabled);
}

class OnMapCreatedEvent extends MapEvent {
  final GoogleMapController controller;
  OnMapCreatedEvent(this.controller);
}

class RestartInitialChargeEvent extends MapEvent {}

class WithPromotionsChangeEvent extends MapEvent {}


