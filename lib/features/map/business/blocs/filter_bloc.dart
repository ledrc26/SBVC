/// Nombre de la clase            : FilterBloc
/// Descripción de la clase       : BLoC encargado de la gestión de estado de los filtros del Mapa. Maneja la interacción entre los eventos de la UI y los casos de uso de mapa y autenticación.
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
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/auth_exports.dart';
import 'package:sbvc/features/map/business/events/filter_event.dart';
import 'package:sbvc/features/map/business/states/filter_state.dart';
import 'package:sbvc/features/map/business/usecases/map_usecase.dart';
import 'package:sbvc/features/map/data/models/store_model.dart';

class FilterBloc extends Bloc<FilterEvent, FilterState>
{
  AuthUsecases authUsecases;
  Completer<GoogleMapController>? controller = Completer<GoogleMapController>();
  MapUsecase mapUsecase;

  FilterBloc(this.authUsecases, this.mapUsecase): super(FilterState())
  {
    on<FilterInitEvent>((event, emit) async
    {
      controller = Completer<GoogleMapController>();
      emit(state.copyWith(controller: controller, isActiveButton: true));
      
      emit(
        state.copyWith(
          controller: controller,
          grade: 0.0,
          typeOfBusiness: "todos",
          onlyOpen: false,
          billing: false,
          paymentMetod: "todos",
          search: '',
          stores: [], 
        )
      );
    });

    on<GradeChanged>((event, emit) 
    {
      emit(state.copyWith(grade: event.grade));    
    });

    on<TypeOfBusinessChanged>((event, emit) 
    {
      emit(state.copyWith(typeOfBusiness: event.typeOfBusiness));
    });

    on<OnlyOpenChanged>((event, emit)  
    {
      emit(state.copyWith(onlyOpen: event.onlyOpen));
    });

    on<BillingChanged>((event, emit) 
    {
      emit(state.copyWith(billing: event.billing));
    });

    on<PaymentMetodChanged>((event, emit) 
    {
      emit(state.copyWith(paymentMetod: event.paymentMetod));
    });

    on<SearchChanged>((event, emit)
    {
      emit(state.copyWith(search: event.search));
    });

    on<LoadData>((event, emit) {
      add(GradeChanged(grade: event.grade));
      add(TypeOfBusinessChanged(typeOfBusiness: event.typeOfBusiness));
      add(BillingChanged(billing: event.billing));
      add(PaymentMetodChanged(paymentMetod: event.paymentMetod));
      add(OnlyOpenChanged(onlyOpen: event.onlyOpen));
    });

    on<SearchStores>((event, emit) async
    {
      try {
        String token = await authUsecases.getUserSession.run();
        if (state.controller == null) 
        {
          return;
        }

        final GoogleMapController mapController = await state.controller!.future;
        final LatLngBounds visibleRegion = await mapController.getVisibleRegion();

        final result = await mapUsecase.filterUsecase.run(
          visibleRegion,
          state.search,
          state.grade ?? 0.0,
          state.typeOfBusiness ?? 'todos',
          state.billing ?? false,
          state.onlyOpen ?? false,
          state.paymentMetod ?? 'todos',
          token,
          event.withPromotions,
        );
        final List<StoreModel>? data;
        String userName = '';
        if (result is Success) 
        {
          if(result.data is Map) 
          {
            data = (result.data['stores'] as List?)?.map((e) => StoreModel.fromJson(e)).toList();
            userName = result.data['user_name']??'';
          }else
          {
            data = (result.data as List?)?.map((e) => StoreModel.fromJson(e)).toList();
          }
          
          emit(
            state.copyWith(
              stores: data, 
              bounds: visibleRegion, 
              isActiveButton: false,
              userName: userName,
              response: result,
            )
          );
        } else if (result is Error) 
        {
        }
      } catch (e) 
      {
      }
    });

    on<FilterReset>((event, emit) 
    {
      emit(
        state.copyWith(
          grade: 0,
          typeOfBusiness: "todos",
          onlyOpen: false,
          billing: false,
          paymentMetod: "todos",
        )
      );
      add(SearchStores(false));
    });

    on<IsActiveButtonChanged>((event, emit) async 
    {
      final GoogleMapController mapController = await state.controller!.future;
      final LatLngBounds visibleRegion = await mapController.getVisibleRegion();
      if (state.bounds != visibleRegion) 
      {
        emit(state.copyWith(isActiveButton: true));
      }
    });

    on<SavePromotions>((event, emit) async
    {
      await mapUsecase.promotionUsecase.save(event.idPromotion, event.nameUser);
    });

    on<ReadPromotions>((event, emit) async
    {
      List<String> idPromotions = await mapUsecase.promotionUsecase.read(event.nameUser);
      emit(state.copyWith(idPromotions: idPromotions));
    });
  }
}