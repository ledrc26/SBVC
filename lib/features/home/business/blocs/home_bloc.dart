/// Nombre de la clase            : HomeBloc
/// Descripción de la clase       : BLoC encargado de la gestión de estado del Menu de opciones. Maneja la interacción entre los eventos de la UI
/// Fecha de creación             : 10/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 10/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/features/auth/auth_exports.dart';
import 'package:sbvc/features/home/business/events/home_event.dart';
import 'package:sbvc/features/home/business/states/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState>
{

  AuthUsecases authUsecases;

  HomeBloc(this.authUsecases): super(HomeState())
  {
    on<ChangeDrawerPageHome>((event, emit)
    {
      emit(state.copyWith(pageIndex: event.pageIndex));
    });
  }

}