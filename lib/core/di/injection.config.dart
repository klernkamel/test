// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/order/data/api/order_api.dart' as _i812;
import '../../features/order/data/repository/order_repository_impl.dart'
    as _i292;
import '../../features/order/domain/repository/order_repository.dart' as _i18;
import '../../features/order/domain/usecase/create_order_usecase.dart' as _i626;
import '../../features/order/presentation/bloc/create_order_bloc.dart' as _i652;
import '../network/dio_client.dart' as _i667;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio);
    gh.factory<_i812.OrderApi>(() => _i812.OrderApi(gh<_i361.Dio>()));
    gh.factory<_i18.OrderRepository>(
      () => _i292.OrderRepositoryImpl(gh<_i812.OrderApi>()),
    );
    gh.factory<_i626.CreateOrderUseCase>(
      () => _i626.CreateOrderUseCase(gh<_i18.OrderRepository>()),
    );
    gh.factory<_i652.CreateOrderBloc>(
      () => _i652.CreateOrderBloc(gh<_i626.CreateOrderUseCase>()),
    );
    return this;
  }
}

class _$DioModule extends _i667.DioModule {}
