/// Nombre de la clase            : MapBloc
/// Descripción de la clase       : BLoC encargado de la gestión de estado del Mapa. Maneja la interacción entre los eventos de la UI y los casos de uso de geolocator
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
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sbvc/features/map/business/events/map_event.dart';
import 'package:sbvc/features/map/business/states/map_state.dart';
import 'package:sbvc/features/map/business/usecases/geolocator_usecases.dart';

class MapBloc extends Bloc<MapEvent, MapState>
{
  GeolocatorUsecases geolocatorUsecases;
  Completer<GoogleMapController> controller = Completer<GoogleMapController>();
  StreamSubscription<ServiceStatus>? _serviceStatusSubscription;

  MapBloc(this.geolocatorUsecases): super(MapState())
  {

    _serviceStatusSubscription = Geolocator.getServiceStatusStream().listen((status) {
      add(UpdateLocationStatusEvent(status == ServiceStatus.enabled));
    });

    on<MapInitEvent>((event, emit) async
    {
      controller = Completer<GoogleMapController>();
      emit(
        state.copyWith(
          controller: controller,
          initialCharge: false
        )
      );  
    });

    on<UpdateLocationStatusEvent>((event, emit) 
    {
      emit(
        state.copyWith(
          isLocationEnabled: event.isEnabled
        )
      );
    });
    
    on<FindPosition>((event, emit) async
    {
      
      try{
        Position position = await geolocatorUsecases.findPositionUsecase.run();  
        final camara = await state.controller!.future;
        await camara.animateCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(
              target: LatLng(position.latitude, position.longitude),
              zoom: 8
            ),
          )
        );
        emit(
          state.copyWith(
            position: position,
            controller: state.controller,
            isLocationEnabled: true,
            initialCharge: true
          )
        );
        print('position lat: ${position.latitude}');
        print('position lat: ${position.longitude}');
      }catch(e)
      {
        emit(state.copyWith(isLocationEnabled: false, initialCharge: false, withPromotions: false));
        print("Error en FindPosition: $e");
      }
    });

    on<CenterOnUserEvent>((event, emit) async 
    {
      bool isEnabled = await Geolocator.isLocationServiceEnabled();
      if (!isEnabled) 
      {
        await geolocatorUsecases.findPositionUsecase.run(); 
        isEnabled = await Geolocator.isLocationServiceEnabled();
        emit(state.copyWith(isLocationEnabled: isEnabled));
        
        if(isEnabled) {
           add(CenterOnUserEvent()); 
        }
        return;
      }

      final result = await geolocatorUsecases.findPositionUsecase.run();
      if (result == null) return;
      Position position = result;
      final camara = await controller.future;
      double currentZoom = await camara.getZoomLevel();
      camara.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(position.latitude, position.longitude), 
          currentZoom  
        )
      );
      emit(state.copyWith(isLocationEnabled: true));
    });

    on<ChangeMapCameraPosition>((event, emit) async {
      GoogleMapController googleMapController = await state.controller!.future;
      googleMapController.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(
              event.lat, 
              event.lng
            ),
            zoom: 13,
            bearing: 0,
          )
        )
      );
    });

    on<RestartInitialChargeEvent>((event, emit) {
      emit(
        state.copyWith(
          initialCharge: false
        )
      );
    });

    on<WithPromotionsChangeEvent>((event, emit) {
      emit(
        state.copyWith(
          withPromotions: false
        )
      );
    });
  }
  @override
  Future<void> close() {
    _serviceStatusSubscription?.cancel();
    return super.close();
  }
}