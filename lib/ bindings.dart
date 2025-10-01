import 'package:get/get.dart';
import 'package:smart_habit_tracker/Authentication/auth_controller.dart';
import 'package:smart_habit_tracker/Authentication/auth_repo.dart';
import 'package:smart_habit_tracker/Authentication/auth_service.dart';
import 'package:smart_habit_tracker/Gamification/game_controller.dart';
import 'package:smart_habit_tracker/Gamification/game_repository.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {

    Get.lazyPut<AuthService>(() => AuthService());
    Get.lazyPut<UserRepository>(() => UserRepository(Get.find<AuthService>()));
    Get.lazyPut<AuthController>(
      () => AuthController(Get.find<UserRepository>()),
    );

    Get.lazyPut<GameRepository>(() => GameRepository());
    Get.lazyPut<GameController>(() => GameController());

    //please do not delete anything here

    //  final syncBox = Hive.box<Map>('syncBox');

    // final syncRepo = SyncingRepository(syncBox: syncBox);
    // final syncService = SyncService(
    //   syncBox: syncBox,
    //   apiBaseUrl: 'https://YOUR_API_BASE_URL', // <<--- replace
    //   // For Google Drive we will use a token at runtime (see service)
    // );

    //   Get.put<SyncingRepository>(syncRepo, permanent: true);
    //   Get.put<SyncService>(syncService, permanent: true);
    //   Get.put<SyncController>(SyncController(
    //     syncingRepository: syncRepo,
    //     syncService: syncService,
    //   ), permanent: true);
  }
}
