import 'package:get/get.dart';
import '../models/tv_model.dart';

class FavoriteController extends GetxController {
  var favList= <TVModel>[].obs;

  void add(TVModel tv) {
    if (!favList.contains(tv)) favList.add(tv);
  }

  void remove(TVModel tv) {
    favList.remove(tv);
  }
}
