// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:sbvc/core/config/app_module.dart' as _i195;
import 'package:sbvc/core/connection/sharef_pref.dart' as _i1044;
import 'package:sbvc/core/repositories/user_repository.dart' as _i211;
import 'package:sbvc/core/services/user_service.dart' as _i3;
import 'package:sbvc/core/usecases/logout_usecase.dart' as _i269;
import 'package:sbvc/core/usecases/user_usecase.dart' as _i662;
import 'package:sbvc/features/auth/business/usecases/auth_usecases.dart'
    as _i1017;
import 'package:sbvc/features/auth/data/repository/auth_repository.dart' as _i3;
import 'package:sbvc/features/auth/data/services/auth_service.dart' as _i442;
import 'package:sbvc/features/map/business/usecases/geolocator_usecases.dart'
    as _i967;
import 'package:sbvc/features/map/business/usecases/map_usecase.dart' as _i171;
import 'package:sbvc/features/map/data/repository/geolocator_repository.dart'
    as _i1039;
import 'package:sbvc/features/map/data/repository/map_repository.dart' as _i253;
import 'package:sbvc/features/map/data/services/map_service.dart' as _i1068;
import 'package:sbvc/features/profile/business/usecases/profile_usecase.dart'
    as _i164;
import 'package:sbvc/features/profile/data/repository/profile_repository.dart'
    as _i823;
import 'package:sbvc/features/profile/data/services/profile_service.dart'
    as _i533;
import 'package:sbvc/features/subscription/business/usecases/subscription_usecase.dart'
    as _i915;
import 'package:sbvc/features/subscription/data/repository/subscription_repository.dart'
    as _i685;
import 'package:sbvc/features/subscription/data/services/subscription_service.dart'
    as _i1064;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.factory<_i1044.SharefPref>(() => appModule.sharefPref);
    gh.factoryAsync<String>(() => appModule.token);
    gh.factory<_i442.AuthService>(() => appModule.authService);
    gh.factory<_i533.ProfileService>(() => appModule.profileService);
    gh.factory<_i3.AuthRepository>(() => appModule.authRepository);
    gh.factory<_i823.ProfileRepository>(() => appModule.profileRepository);
    gh.factory<_i1039.GeolocatorRepository>(
      () => appModule.geolocatorRepository,
    );
    gh.factory<_i1017.AuthUsecases>(() => appModule.authUsecases);
    gh.factory<_i164.ProfileUsecase>(() => appModule.profileUsecase);
    gh.factory<_i967.GeolocatorUsecases>(() => appModule.geolocatorUsecases);
    gh.factory<_i1068.MapService>(() => appModule.mapService);
    gh.factory<_i253.MapRepository>(() => appModule.mapRepository);
    gh.factory<_i171.MapUsecase>(() => appModule.mapUsecase);
    gh.factory<_i1064.SubscriptionService>(() => appModule.subscriptionService);
    gh.factory<_i685.SubscriptionRepository>(
      () => appModule.subscriptionRepository,
    );
    gh.factory<_i915.SubscriptionUsecase>(() => appModule.subscriptionUsecase);
    gh.factory<_i3.UserService>(() => appModule.userService);
    gh.factory<_i211.UserRepository>(() => appModule.userRepository);
    gh.factory<_i662.UserUsecase>(() => appModule.userUsecase);
    gh.factory<_i269.LogoutUsecase>(() => appModule.logoutUsecase);
    return this;
  }
}

class _$AppModule extends _i195.AppModule {}
