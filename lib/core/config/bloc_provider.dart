/// Nombre de la clase            : bloc_provider
/// Descripción de la clase       : Lista global de proveedores BLoC (MultiBlocProvider). Inicializa e inyecta las dependencias necesarias utilizando el Service Locator (GetIt).
/// Fecha de creación             : 11/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 11/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        : 18/11/2025
/// Folio de mantenimiento        : 0003
/// Tipo de mantenimiento         : Corrección
/// Descripción del mantenimiento : Se agregaron los BLoC de Store, Recuperar Contraseña y Restablecer Contraseña al listado de proveedores BLoC para su correcta inyección y uso en la aplicación.
/// Responsable                   : Eduardo de Rosas Carlos
/// Revisor                       : Josué Sánchez Domínguez

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/blocs/user_bloc.dart';
import 'package:sbvc/core/config/injection.dart';
import 'package:sbvc/core/usecases/logout_usecase.dart';
import 'package:sbvc/core/usecases/user_usecase.dart';
import 'package:sbvc/features/auth/auth_exports.dart';
import 'package:sbvc/features/auth/business/events/register_event.dart';
import 'package:sbvc/features/home/home_export.dart';
import 'package:sbvc/features/map/business/bloc/filter_bloc.dart';
import 'package:sbvc/features/map/business/bloc/map_bloc.dart';
import 'package:sbvc/features/map/business/bloc/store_bloc.dart';
import 'package:sbvc/features/map/business/event/map_event.dart';
import 'package:sbvc/features/map/business/bloc/payment_type_bloc.dart';
import 'package:sbvc/features/map/business/usecases/geolocator_usecases.dart';
import 'package:sbvc/features/map/business/usecases/map_usecase.dart';
import 'package:sbvc/features/profile/business/bloc/profile_update_bloc.dart';
import 'package:sbvc/features/profile/business/usecases/profile_usecase.dart';
import 'package:sbvc/features/subscription/business/bloc/subscription_bloc.dart';
import 'package:sbvc/features/subscription/business/usecases/subscription_usecase.dart';

List<BlocProvider> blocProvider = [
  BlocProvider<LoginBloc>(create: (context)=> LoginBloc(locator<AuthUsecases>())),
  BlocProvider<RegisterBloc>(create: (context)=> RegisterBloc(locator<AuthUsecases>())..add(RegisterInitEvent())),
  BlocProvider<HomeBloc>(create: (context) => HomeBloc(locator<AuthUsecases>())),
  BlocProvider<ProfileUpdateBloc>(create: (context) => ProfileUpdateBloc(locator<ProfileUsecase>(), locator<AuthUsecases>())),
  BlocProvider<MapBloc>(create: (context) => MapBloc(locator<GeolocatorUsecases>())..add(MapInitEvent())),
  BlocProvider<FilterBloc>(create: (context) => FilterBloc(locator<AuthUsecases>(), locator<MapUsecase>())),
  BlocProvider<PaymentTypeBloc>(create: (context) => PaymentTypeBloc(locator<MapUsecase>(), locator<AuthUsecases>())),
  BlocProvider<SubscriptionBloc>(create: (context) => SubscriptionBloc(locator<AuthUsecases>(), locator<SubscriptionUsecase>())),
  BlocProvider<StoreBloc>(create: (context) => StoreBloc(locator<MapUsecase>(), locator<AuthUsecases>())),
  BlocProvider<RecoverPassBloc>(create: (context) => RecoverPassBloc(locator<AuthUsecases>(),)),
  BlocProvider<ResetePassBloc>(create: (context) => ResetePassBloc(locator<AuthUsecases>())),
  BlocProvider<UserBloc>(create: (context) => UserBloc(locator<UserUsecase>(), locator<LogoutUsecase>())),
]; 