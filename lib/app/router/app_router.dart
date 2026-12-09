import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/constants/app_constants.dart';
import '../../features/notices/presentation/screens/notice_screen.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppConstants.noticesRoutePath,
    routes: <RouteBase>[
      GoRoute(
        path: AppConstants.noticesRoutePath,
        name: AppConstants.noticesRouteName,
        builder: (context, state) => const NoticeScreen(),
      ),
    ],
  );
}
