import 'package:get/get.dart';
import 'package:wanriteyo/controllers/CategorySearchController.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/controllers/RecipeController.dart';


class myBindings implements Bindings {
  void dependencies() {
    Get.lazyPut(() => HomeController(), fenix: true);
    Get.lazyPut(() => RecipeController(), fenix: true);
    Get.lazyPut(() => CategorySearchController(), fenix: true);
  }
}
