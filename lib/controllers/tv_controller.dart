import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/tv_model.dart';

class TVController extends GetxController {
  var tvList = <TVModel>[].obs;
  var loading = true.obs;

  final api = ApiService();

  @override
  void onInit() {
    loadTV();
    super.onInit();
  }

  Future loadTV() async {
    loading(true);
    final res = await api.getTVShows();
    tvList.value = (res.data as List)
        .map((e) => TVModel.fromJson(e))
        .toList();
    loading(false);
  }
}
