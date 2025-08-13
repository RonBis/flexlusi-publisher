import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:publisher/features/common/exports.dart';
import 'package:publisher/features/gallery/exports.dart';
import 'package:publisher/features/settings/exports.dart';

enum AppRoute {
  gallery,
  music,
  magazine,
  settings;

  String get path => {gallery: '/gallery', music: '/music', magazine: '/magazine', settings: '/settings'}[this]!;
}

final appRouter = GoRouter(
  initialLocation: AppRoute.gallery.path,
  debugLogDiagnostics: true,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, _, navShell) => NavigationScaffold(navShell: navShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoute.gallery.path,
              builder: (ctx, _) => GalleryScreen(
                viewModel: GalleryViewModel(galleryRepository: ctx.read<GalleryRepository>()),
              ),
            ),
          ],
        ),
        // StatefulShellBranch(
        //   routes: [
        //     // TODO: Change screen widgets
        //     GoRoute(
        //       path: AppRoute.music.path,
        //       builder: (ctx, _) => GalleryScreen(
        //         viewModel: GalleryViewModel(galleryRepository: ctx.read<GalleryRepository>()),
        //       ),
        //     ),
        //   ],
        // ),
        // StatefulShellBranch(
        //   routes: [
        //     // TODO: Change screen widget
        //     GoRoute(
        //       path: AppRoute.magazine.path,
        //       builder: (ctx, _) => GalleryScreen(
        //         viewModel: GalleryViewModel(galleryRepository: ctx.read<GalleryRepository>()),
        //       ),
        //     ),
        //   ],
        // ),
        StatefulShellBranch(
          routes: [GoRoute(path: AppRoute.settings.path, builder: (_, _) => SettingsScreen())],
        ),
      ],
    ),
  ],
);
