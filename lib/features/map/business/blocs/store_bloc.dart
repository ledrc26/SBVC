/// Nombre de la clase            : StoreBloc
/// Descripción de la clase       : BLoC encargado de la gestión de estado de la store. Maneja la interacción entre los eventos de la UI y los casos de uso relacionados con las tiendas.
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

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/auth_exports.dart';
import 'package:sbvc/features/map/business/events/store_event.dart';
import 'package:sbvc/features/map/business/states/store_state.dart';
import 'package:sbvc/features/map/business/usecases/map_usecase.dart';
import 'package:sbvc/features/map/data/models/store_model.dart';

class StoreBloc extends Bloc<StoreEvent, StoreState>
{
  AuthUsecases authUsecases;
  MapUsecase mapUsecase;
  StoreBloc(this.mapUsecase, this.authUsecases) : super(StoreState())
  {
    on<RestartStoreEvent>((event, emit) 
    {
      emit(state.copyWith(storeResource: null));
    });

    on<GetStoreEvent>((event, emit) async 
    {
      emit(state.copyWith(storeResource: Loading()));
      String token = await authUsecases.getUserSession.run();
      Resource response = await mapUsecase.storeUsecase.run(event.storeId, token);
      emit(state.copyWith(storeResource: response));
    });

    on<GetInfoStoreEvent>((event, emit) async
    {
      emit(state.copyWith(storeResource: state.storeResource, infoStoreResource: Loading()));
      String token = await authUsecases.getUserSession.run();
      Resource response = await mapUsecase.infoStoreUsecase.run(
        event.storeId, 
        token, 
        lat: event.userLat, 
        lng: event.userLng,
      );
      emit(state.copyWith(storeResource: response is Unauthorized? response: state.storeResource, infoStoreResource: response));
    });

    on<VerifyStoreEvent>((event, emit) async 
    {
      String token = await authUsecases.getUserSession.run();
      Resource response = await mapUsecase.infoStoreUsecase.verify(
        event.storeId, 
        event.exists, 
        token,
      );
       
      if (response is Success) 
      {
        add(GetInfoStoreEvent(
          storeId: event.storeId,
          userLat: event.userLat,
          userLng: event.userLng,
        ));
      }else if(response is Unauthorized)
      {
        emit(state.copyWith(storeResource: response));
      } 
    });

    on<GetMenuStoreEvent>((event, emit) async
    {
      emit(state.copyWith(storeResource: state.storeResource, menuStoreResource: Loading()));
      String token = await authUsecases.getUserSession.run();
      Resource response = await mapUsecase.menuStoreUsecase.run(event.storeId, token);
      emit(state.copyWith(storeResource: response is Unauthorized? response: state.storeResource, menuStoreResource: response));
    });

    on<GetPromotionStoreEvent>((event, emit) async
    {
      emit(state.copyWith(storeResource: state.storeResource, promotionStoreResource: Loading()));
      String token = await authUsecases.getUserSession.run();
      Resource response = await mapUsecase.promotionsStoreUsecase.run(event.storeId, token);
      emit(state.copyWith(storeResource: response is Unauthorized? response: state.storeResource, promotionStoreResource: response));
    });

    on<GetReviewsStoreEvent>((event, emit) async
    {
      emit(state.copyWith(storeResource: state.storeResource, reviewsStoreResource: Loading()));
      String token = await authUsecases.getUserSession.run();
      Resource response = await mapUsecase.reviewStoreUsecase.get(event.storeId, token);
      emit(state.copyWith(storeResource: response is Unauthorized? response: state.storeResource, reviewsStoreResource: response));
    });

    on<SubmitReviewStore>((event, emit) async
    {
      emit(state.copyWith(storeResource: state.storeResource, reviewsStoreResource: Loading()));
      String token = await authUsecases.getUserSession.run();
      Resource response = await mapUsecase.reviewStoreUsecase.post(
        event.storeId, 
        token, 
        event.comment, 
        event.rating,
      );
      if (response is Success) 
      {
        StoreModel store = (state.storeResource as Success).data;
        emit(
          state.copyWith(
            storeResource: Success(StoreModel(
              id: store.id, 
              name: store.name, 
              rating: response.data['new_average'].toString(), 
              isOpen: store.isOpen, 
              todayModel: store.todayModel,
            )),
            reviewsStoreResource: Loading(),
          )
        );
      }else if(response is Unauthorized)
      {
        emit(state.copyWith(storeResource: response));
      }
      add(GetReviewsStoreEvent(storeId: event.storeId));
    });

    on<DeleteReviewStore>((event, emit) async
    {
      emit(state.copyWith(storeResource: state.storeResource, reviewsStoreResource: Loading()));
      String token = await authUsecases.getUserSession.run();
      Resource response = await mapUsecase.reviewStoreUsecase.delete(event.storeId, token);
      if (response is Success) 
      {
        StoreModel store = (state.storeResource as Success).data;
        emit(
          state.copyWith(
            storeResource: Success(StoreModel(
              id: store.id, 
              name: store.name, 
              rating: response.data['new_average'].toString(), 
              isOpen: store.isOpen, 
              todayModel: store.todayModel,
            )),
            reviewsStoreResource: Loading(),
          )
        );
      }else if(response is Unauthorized)
      {
        emit(state.copyWith(storeResource: response));
      }
      add(GetReviewsStoreEvent(storeId: event.storeId));
      
    });

    on<UpdateReviewStore>((event, emit) async
    {
      emit(state.copyWith(storeResource: state.storeResource, reviewsStoreResource: Loading()));
      String token = await authUsecases.getUserSession.run();
      Resource response = await mapUsecase.reviewStoreUsecase.update(
        event.storeId, 
        token, 
        event.comment, 
        event.rating,
      );
      if (response is Success) 
      {
        StoreModel store = (state.storeResource as Success).data;
        emit(
          state.copyWith(
            storeResource: Success(StoreModel(
              id: store.id, 
              name: store.name, 
              rating: response.data['new_average'].toString(), 
              isOpen: store.isOpen, 
              todayModel: store.todayModel,
            )),
            reviewsStoreResource: Loading(),
          )
        );
      }else if(response is Unauthorized)
      {
        emit(state.copyWith(storeResource: response));
      }
      add(GetReviewsStoreEvent(storeId: event.storeId));
    });

    on<ChangeDrawerPage>((event, emit)
    {
      emit(state.copyWith(storeResource: state.storeResource,selectedIndex: event.pageIndex));
    });
  }
}