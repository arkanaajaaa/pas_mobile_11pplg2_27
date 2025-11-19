import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/TvshowController.dart';
import 'package:pas_mobile_11pplg2_27/helpers/databaseHelper.dart';
import 'package:pas_mobile_11pplg2_27/models/tvshowModel.dart';
class FavoriteController extends GetxController {
  final DbService _db = DbService();

  var isLoading = false.obs;
  var bookmarks = <TvshowModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadBookmarks();
  }

  Future<void> loadBookmarks() async {
    try {
      isLoading.value = true;
      final list = await _db.getBookmarks();
      bookmarks.assignAll(list);
    } catch (e) {
      bookmarks.clear();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> removeBookmark(int id) async {
    try {
      await _db.deleteBookmark(id);
      bookmarks.removeWhere((p) => p.id == id);
      bookmarks.refresh();
      if (Get.isRegistered<Tvshowcontroller>()) {
        try {
          final sc = Get.find<Tvshowcontroller>();
          await sc.loadBookmarks();
        } catch (_) {}
      }
    } catch (e) {
      rethrow;
    }
  }
}