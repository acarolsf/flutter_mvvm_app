import 'package:flutter_mvvm_app/core/network/rest_manager.dart';
import 'package:flutter_mvvm_app/core/router/app_router.dart';
import 'package:flutter_mvvm_app/core/session/user_session_viewmodel.dart';
import 'package:flutter_mvvm_app/core/storage/local_storage_service.dart';
import 'package:flutter_mvvm_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_mvvm_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_mvvm_app/features/auth/data/storage/auth_storage.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/get_cached_session_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class AuthModule {
  static List<SingleChildWidget> providers({
    required RestManager rest,
    required LocalStorageService localStorageService,
    required UserSessionViewModel session,
  }) {

    // Storage
    final authStorage = AuthStorage(localStorageService);
    
    // Data Sources
    final authDataSource = AuthRemoteDataSourceImpl(rest);

    // Repositories
    final authRepository = AuthRepositoryImpl(authDataSource, authStorage);

    // Use Cases
    final signInUseCase = SignInUseCase(authRepository);
    final signUpUseCase = SignUpUseCase(authRepository);
    final signOutUsecase = SignOutUsecase(authRepository);
    final getCachedSessionUseCase = GetCachedSessionUseCase(authRepository);

    // ViewModel
    final authViewModel = AuthViewModel(
      storageService: localStorageService,
      signInUseCase: signInUseCase,
      signUpUseCase: signUpUseCase,
      signOutUsecase: signOutUsecase,
      getCachedSessionUseCase: getCachedSessionUseCase,
      session: session,
    );

    // Router
    final appRouter = AppRouter(authViewModel);

    return [
      ChangeNotifierProvider(create: (_) => authViewModel),
      Provider<AppRouter>.value(value: appRouter),
    ];
  }
}
