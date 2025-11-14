/// Nombre de la clase            : AppModule
/// Descripción de la clase       : Módulo de inyección de dependencias (Injectable). Registra y provee instancias de Repositorios, Servicios y Casos de Uso para toda la aplicación.
/// Fecha de creación             : 11/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 11/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:injectable/injectable.dart';
import 'package:sbvc/core/connection/sharef_pref.dart';
import 'package:sbvc/core/repositories/user_implement_repsitory.dart';
import 'package:sbvc/core/repositories/user_repository.dart';
import 'package:sbvc/core/services/user_service.dart';
import 'package:sbvc/core/usecases/get_user_session_usecase.dart';
import 'package:sbvc/core/usecases/save_user_session_usecase.dart';
import 'package:sbvc/core/usecases/user_usecase.dart';
import 'package:sbvc/features/auth/business/usecases/auth_usecases.dart';
import 'package:sbvc/features/auth/business/usecases/login_usecase.dart';
import 'package:sbvc/core/usecases/logout_usecase.dart';
import 'package:sbvc/features/auth/business/usecases/recover_pass_usecase.dart';
import 'package:sbvc/features/auth/business/usecases/register_usecase.dart';
import 'package:sbvc/features/auth/business/usecases/reset_pass_usecases.dart';
import 'package:sbvc/features/auth/data/repository/auth_repository.dart';
import 'package:sbvc/features/auth/data/repository/auth_implementation_repository.dart';
import 'package:sbvc/features/auth/data/services/auth_service.dart';
import 'package:sbvc/features/map/business/usecases/create_marker_usecase.dart';
import 'package:sbvc/features/map/business/usecases/find_position_usecase.dart';
import 'package:sbvc/features/map/business/usecases/geolocator_usecases.dart';
import 'package:sbvc/features/map/business/usecases/get_marker_usecase.dart';
import 'package:sbvc/features/map/business/usecases/info_store_usecase.dart';
import 'package:sbvc/features/map/business/usecases/map_usecase.dart';
import 'package:sbvc/features/map/business/usecases/menu_store_usecase.dart';
import 'package:sbvc/features/map/business/usecases/payment_types_usecase.dart';
import 'package:sbvc/features/map/business/usecases/filter_usecase.dart';
import 'package:sbvc/features/map/business/usecases/promotion_usecase.dart';
import 'package:sbvc/features/map/business/usecases/promotions_store_usecase.dart';
import 'package:sbvc/features/map/business/usecases/review_store_usecase.dart';
import 'package:sbvc/features/map/business/usecases/store_usecase.dart';
import 'package:sbvc/features/map/data/repository/geolocator_repository.dart';
import 'package:sbvc/features/map/data/repository/geolocator_repository_implementation.dart';
import 'package:sbvc/features/map/data/repository/map_implementation_repository.dart';
import 'package:sbvc/features/map/data/repository/map_repository.dart';
import 'package:sbvc/features/map/data/services/map_service.dart';
import 'package:sbvc/features/profile/business/usecases/profile_usecase.dart';
import 'package:sbvc/features/profile/business/usecases/update_profile_usecase.dart';
import 'package:sbvc/features/profile/data/repository/profile_repository.dart';
import 'package:sbvc/features/profile/data/repository/profile_repository_implemets.dart';
import 'package:sbvc/features/profile/data/services/profile_service.dart';
import 'package:sbvc/features/subscription/business/usecases/account_type_usecase.dart';
import 'package:sbvc/features/subscription/business/usecases/confirm_payment_usecase.dart';
import 'package:sbvc/features/subscription/business/usecases/pay_with_paypal_usecase.dart';
import 'package:sbvc/features/subscription/business/usecases/subscription_usecase.dart';
import 'package:sbvc/features/subscription/data/repository/subscription_implementation_repository.dart';
import 'package:sbvc/features/subscription/data/repository/subscription_repository.dart';
import 'package:sbvc/features/subscription/data/services/subscription_service.dart';

@module
abstract class AppModule 
{

  @injectable
  SharefPref get sharefPref => SharefPref();

  @injectable
  Future<String> get token async
  {
    String token = '';
    final userSession = await sharefPref.read('user');
    if(userSession != null)
    {
      token = userSession;
    }
    return token;
  }

  @injectable
  AuthService get authService => AuthService();

  @injectable
  ProfileService get profileService => ProfileService(token);

  @injectable
  AuthRepository get authRepository => AuthImplementationRepository(authService, sharefPref);

  @injectable
  ProfileRepository get profileRepository => ProfileRepositoryImplemets(profileService);

  @injectable
  GeolocatorRepository get geolocatorRepository => GeolocatorRepositoryImplementation();

  @injectable
  AuthUsecases get authUsecases => AuthUsecases(
    login: LoginUseCase(authRepository),
    register: RegisterUsecase(authRepository),
    saveUserSession: SaveUserSessionUsecase(authRepository),
    getUserSession: GetUserSessionUsecase(authRepository),
    recoverPassUsecase: RecoverPassUsecase(authRepository),
    resetPassUsecases: ResetPassUsecases(authRepository)
  );

  @injectable
  ProfileUsecase get profileUsecase => ProfileUsecase(
    update: UpdateProfileUsecase(profileRepository)
  );

  @injectable
  GeolocatorUsecases get geolocatorUsecases => GeolocatorUsecases(
    findPositionUsecase: FindPositionUsecase(geolocatorRepository),
    createMarkerUsecase: CreateMarkerUsecase(geolocatorRepository),
    getMarkerUsecase: GetMarkerUsecase(geolocatorRepository)
  );

  @injectable
  MapService get mapService => MapService();

  @injectable
  MapRepository get mapRepository => MapImplementationRepository(mapService, sharefPref);

  @injectable
  MapUsecase get mapUsecase => MapUsecase(
    paymentTypesUsecase: PaymentTypesUsecase(mapRepository),
    filterUsecase: FilterUsecase(mapRepository),
    storeUsecase: StoreUsecase(mapRepository),
    infoStoreUsecase: InfoStoreUsecase(mapRepository),
    menuStoreUsecase: MenuStoreUsecase(mapRepository),
    promotionsStoreUsecase: PromotionsStoreUsecase(mapRepository),
    reviewStoreUsecase: ReviewStoreUsecase(mapRepository),
    promotionUsecase: PromotionUsecase(mapRepository,)
  );

  @injectable
  SubscriptionService get subscriptionService => SubscriptionService();

  @injectable
  SubscriptionRepository get subscriptionRepository => SubscriptionImplementationRepository(subscriptionService);

  @injectable
  SubscriptionUsecase get subscriptionUsecase => SubscriptionUsecase(
    accountTypeUsecase: AccountTypeUsecase(subscriptionRepository),
    payWithPaypalUsecase: PayWithPaypalUsecase(subscriptionRepository),
    confirmPaymentUsecase: ConfirmPaymentUsecase(subscriptionRepository)
  );

  @injectable
  UserService get userService => UserService(token);

  @injectable
  UserRepository get userRepository => UserImplementRepsitory(userService, sharefPref);

  @injectable
  UserUsecase get userUsecase => UserUsecase(userRepository);

  @injectable 
  LogoutUsecase get logoutUsecase => LogoutUsecase(userRepository);
}