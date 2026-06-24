import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:information_app/config/helpers/slide_page.dart';
import 'package:information_app/presentation/providers/auth_repository.dart';
import 'package:information_app/presentation/screens/player_description.dart';
import 'package:information_app/presentation/views/forgot_password_view.dart';
import 'package:information_app/presentation/views/home_view.dart';
import 'package:information_app/presentation/views/sign_in_view.dart';
import 'package:information_app/presentation/views/sign_up_view.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'app_router.g.dart';

@riverpod
GoRouter appRouter(Ref ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: ValueNotifier(authState),
    redirect: (context, state) {
      final user = authState.value;
      final location = state.matchedLocation;
      final isPublicRoute =
          location == '/'  || location == '/signup' || location == '/resetPass';

      if (user == null) {
        return isPublicRoute ? null : '/';
      }

      if (location == '/') {
        return '/home/0';
      }

      return null;
    },
    routes: [
      // GoRoute(
      //   path: '/',
      //   pageBuilder: (context, state) =>
      //       slidePage(state: state, child: LoginView()),
      // ),
      GoRoute(
        path: '/',
        pageBuilder: (context, state) =>
            slidePage(state: state, child: SignInView()),
      ),
      GoRoute(
        path: '/signup',
        pageBuilder: (context, state) =>
            slidePage(state: state, child: SignUpView()),
      ),
      GoRoute(
        path: '/resetPass',
        pageBuilder: (context, state) =>
            slidePage(state: state, child: ForgotPasswordView()),
      ),
      GoRoute(
        path: '/player',
        pageBuilder: (context, state) =>
            slidePage(state: state, child: PlayerDescription()),
      ),
      GoRoute(
        path: '/home/:page',
        pageBuilder: (context, state) => noTransitionPage(
          state: state,
          child: HomeView(
            pageIndex: int.parse(state.pathParameters['page'] ?? '0'),
          ),
        ),
      ),
    ],
  );
}
