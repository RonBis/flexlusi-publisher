import 'package:provider/provider.dart';
import 'package:publisher/features/common/exports.dart';
import 'package:publisher/features/gallery/exports.dart';

final providers = [
  Provider<CloudinaryAdminApiClient>(create: (_) => CloudinaryAdminApiClient()),
  Provider<TursoHttpClient>(create: (_) => TursoHttpClient()),

  Provider<GalleryRepository>(
    create: (ctx) => GalleryRepositoryImpl(
      tursoGalleryApiService: ctx
          .read<TursoHttpClient>()
          .client
          .getService<TursoGalleryApiService>(),
      cloudinaryAdminApiService: ctx
          .read<CloudinaryAdminApiClient>()
          .client
          .getService<CloudinaryAdminApiService>(),
    ),
  ),

  // UI
  ChangeNotifierProvider<BottomNavigationFabProvider>(create: (_) => BottomNavigationFabProvider()),
];
