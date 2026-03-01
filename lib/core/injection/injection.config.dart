// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:clean_arch_boilerplate/core/network/network_module.dart'
    as _i822;
import 'package:clean_arch_boilerplate/features/posts/data/data_sources/post_remote_data_source.dart'
    as _i184;
import 'package:clean_arch_boilerplate/features/posts/data/repositories/post_repository_impl.dart'
    as _i532;
import 'package:clean_arch_boilerplate/features/posts/domain/repositories/post_repository.dart'
    as _i845;
import 'package:clean_arch_boilerplate/features/posts/domain/usecases/get_posts.dart'
    as _i137;
import 'package:clean_arch_boilerplate/features/posts/presentation/bloc/posts_bloc.dart'
    as _i19;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final networkModule = _$NetworkModule();
    gh.lazySingleton<_i361.Dio>(() => networkModule.dio);
    gh.lazySingleton<_i184.PostRemoteDataSource>(
      () => _i184.PostRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i845.PostRepository>(
      () => _i532.PostRepositoryImpl(gh<_i184.PostRemoteDataSource>()),
    );
    gh.lazySingleton<_i137.GetPosts>(
      () => _i137.GetPosts(gh<_i845.PostRepository>()),
    );
    gh.factory<_i19.PostsBloc>(() => _i19.PostsBloc(gh<_i137.GetPosts>()));
    return this;
  }
}

class _$NetworkModule extends _i822.NetworkModule {}
