import 'package:go_router/go_router.dart';
import 'package:third_eye/src/app.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/pages/setter/home/entries/entries_view.dart';
import 'package:third_eye/src/pages/setter/home/list/list_view.dart';

import 'src/pages/setter/setter.dart';

class AppRouter {
  final DataController dataController;
  final AuthController authController;
  late GoRouter router;

  AppRouter({
    required this.dataController,
    required this.authController,
  }) {
    router = GoRouter(
      routes: [
        ShellRoute(
          routes: [
            GoRoute(
              path: Setter.routeName,
              builder: (context, state) => Setter(
                authController: authController,
                dataController: dataController,
              ),
            ),
            GoRoute(
              path: EntriesView.routeName,
              builder: (context, state) => EntriesView(
                dataController: dataController,
              ),
            ),
            GoRoute(
              path: ListsView.routeName,
              builder: (context, state) => ListsView(
                dataController: dataController,
              ),
            ),
          ],
          builder: (context, state, child) {
            return Nav(
              dataController: dataController,
              authController: authController,
              child: child,
            );
          },
        )
      ],
    );
  }
}
