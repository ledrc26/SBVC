/// Nombre de la clase            : AppModule
/// Descripción de la clase       : Módulo de inyección de dependencias (Injectable). Registra y provee instancias de Repositorios, Servicios y Casos de Uso para toda la aplicación.
/// Fecha de creación             : 11/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 11/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        : 18/11/2025
/// Folio de mantenimiento        : 0004
/// Tipo de mantenimiento         : Corrección
/// Descripción del mantenimiento : Se agregaron los BLoC de Store, Recuperar Contraseña y Restablecer Contraseña al listado de proveedores BLoC para su correcta inyección y uso en la aplicación.
/// Responsable                   : Eduardo de Rosas Carlos
/// Revisor                       : Josué Sánchez Domínguez
/// Fecha de mantenimiento        : 08/12/2025
/// Folio de mantenimiento        : 0007
/// Tipo de mantenimiento         : Corrección
/// Descripción del mantenimiento : Se corrigieron las instancias de los casos de uso y repositorios para asegurar que todas las dependencias necesarias sean inyectadas correctamente, evitando errores en tiempo de ejecución relacionados con dependencias no resueltas.
/// Responsable                   : Eduardo de Rosas Carlos
/// Revisor                       : Josué Sánchez Domínguez

import 'package:injectable/injectable.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/auth/auth_exports.dart';
import 'package:sbvc/features/map/map_exports.dart';

@module
abstract class AppModule 
{

  @injectable
  SharedPrefConecction get sharefPref => SharedPrefConecction();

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
  GeolocatorRepository get geolocatorRepository => GeolocatorImplementRepository();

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