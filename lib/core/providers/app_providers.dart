import 'package:flutter_mvvm_app/core/network/rest_manager_impl.dart';
import 'package:flutter_mvvm_app/core/providers/modules/auth_module.dart';
import 'package:flutter_mvvm_app/core/session/user_session_viewmodel.dart';
import 'package:flutter_mvvm_app/core/storage/local_storage_service.dart';
import 'package:flutter_mvvm_app/core/network/rest_manager.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class AppProviders {
  static Future<List<SingleChildWidget>> initialize() async {
    // Infrastructure
    final rest = RestManagerImpl();
    final localStorageService = await LocalStorageService.getInstance();

    final session = UserSessionViewModel();

    return [
      Provider<RestManager>.value(value: rest),
      Provider<LocalStorageService>.value(value: localStorageService),
      
      // Manter sempre aqui no início
      ChangeNotifierProvider(create: (_) => session),
      
      ...AuthModule.providers(
          rest: rest,
          localStorageService: localStorageService,
          session: session)
    ];
  }
}
