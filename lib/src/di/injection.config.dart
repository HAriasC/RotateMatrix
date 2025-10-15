// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:delosi_rotate_matrix/src/data/repositories/matrix_repository_impl.dart'
    as _i864;
import 'package:delosi_rotate_matrix/src/domain/repositories/matrix_repository.dart'
    as _i917;
import 'package:delosi_rotate_matrix/src/domain/usecases/rotate_matrix_usecase.dart'
    as _i1025;
import 'package:delosi_rotate_matrix/src/presentation/bloc/rotate_bloc.dart'
    as _i876;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.lazySingleton<_i917.MatrixRepository>(
        () => _i864.MatrixRepositoryImpl());
    gh.factory<_i1025.RotateMatrixUsecase>(
        () => _i1025.RotateMatrixUsecase(gh<_i917.MatrixRepository>()));
    gh.factory<_i876.RotateBloc>(
        () => _i876.RotateBloc(gh<_i1025.RotateMatrixUsecase>()));
    return this;
  }
}
