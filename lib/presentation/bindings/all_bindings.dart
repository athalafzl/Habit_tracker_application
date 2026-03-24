import 'package:get/get.dart';
import 'package:habit_tracker_app/data/datasources/local_database.dart';
import 'package:habit_tracker_app/data/repositories/habit_repository_impl.dart';
import 'package:habit_tracker_app/domain/repositories/habit_repository.dart';
import 'package:habit_tracker_app/domain/usecases/habit_usecases.dart';
import 'package:habit_tracker_app/presentation/controllers/habit_controller.dart';
import 'package:habit_tracker_app/presentation/controllers/bottomnav_controller.dart';
import 'package:habit_tracker_app/presentation/pages/add.dart';
import 'package:habit_tracker_app/presentation/pages/history.dart';
import 'package:habit_tracker_app/presentation/pages/home.dart';
import 'package:habit_tracker_app/presentation/pages/settings.dart';

class AllBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(DatabaseInstance());
    Get.lazyPut<HabitRepository>(() => HabitRepositoryImpl(Get.find<DatabaseInstance>()));
    Get.lazyPut(() => HabitUseCases(Get.find<HabitRepository>()));
    
    Get.put(HabitController());
    Get.put(BottomNavController());

    Get.lazyPut(() => HomePage());
    Get.lazyPut(() => AddPage());
    Get.lazyPut(() => HistoryPage());
    Get.lazyPut(() => SettingsPage());
  }
}
