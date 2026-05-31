// lib/core/router/app_router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_mvvm_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:flutter_mvvm_app/features/auth/presentation/views/welcome_view.dart';
import 'package:flutter_mvvm_app/features/auth/presentation/views/login_view.dart';
import 'package:flutter_mvvm_app/features/auth/presentation/views/register_view.dart';
import 'package:flutter_mvvm_app/features/home/presentation/views/home_view.dart';

class AppRouter {
  final AuthViewModel authViewModel;

  late final GoRouter router;

  AppRouter(this.authViewModel) {
    router = createRouter(authViewModel);
  }

  GoRouter createRouter(AuthViewModel authViewModel) {
    return GoRouter(
      initialLocation: '/',
      // Redirect protege rotas autenticadas — sem isso, o usuário
      // poderia acessar /home diretamente pela URL
      redirect: (BuildContext context, GoRouterState state) {
        final isAuthenticated = authViewModel.isAuthenticated;
        final isOnAuthRoute = state.matchedLocation == '/login' ||
            state.matchedLocation == '/register' ||
            state.matchedLocation == '/';

        // Usuário não autenticado tentando acessar rota protegida
        if (!isAuthenticated && !isOnAuthRoute) return '/';

        // Usuário já autenticado tentando acessar tela de login/welcome
        if (isAuthenticated && isOnAuthRoute) return '/home';

        return null; // sem redirecionamento
      },
      // refreshListenable faz o redirect ser reavaliado toda vez
      // que o AuthViewModel notifica uma mudança
      refreshListenable: authViewModel,
      routes: [
        GoRoute(
          path: '/',
          builder: (_, __) => const WelcomeView(),
        ),
        GoRoute(
          path: '/login',
          builder: (_, __) => const LoginView(),
        ),
        GoRoute(
          path: '/register',
          builder: (_, __) => const RegisterView(),
        ),
        GoRoute(
          path: '/home',
          builder: (_, __) => const HomeView(),
        ),
      ],
    );
  }
}
