import 'package:get/get.dart';
import 'package:i_declare/core/helper/shared_prefarences_helper.dart';

class FavoriteController extends GetxController {
  final SharedPreferencesHelper _prefsHelper = SharedPreferencesHelper();
  var favoriteImages = <String>[].obs;
  var favoriteJsonImage = <String>[].obs;
  @override
  void onInit() {
    super.onInit();
    getData();
  }

  void toggleFavorite(
    String imageUrl,
  ) {
    if (favoriteImages.contains(imageUrl)) {
      favoriteImages.remove(imageUrl);
    } else {
      favoriteImages.add(imageUrl);
    }
    saveFavorites();
  }

  void toggleFavoriteJson(
    String text,
  ) {
    if (favoriteJsonImage.contains(text)) {
      favoriteJsonImage.remove(text);
    } else {
      favoriteJsonImage.add(text);
    }
    saveFavorites();
  }

  bool isFavorite(String imageUrl) {
    return favoriteImages.contains(imageUrl);
  }

  bool isFavoriteJson(String text) {
    return favoriteJsonImage.contains(text);
  }

  Future<void> saveFavorites() async {
    _prefsHelper.init();
    _prefsHelper.saveStringList('favorites', favoriteImages);
    _prefsHelper.saveStringList('favoritesJson', favoriteJsonImage);
  }

  Future<void> getData() async {
    _prefsHelper.init();
    favoriteImages.value = _prefsHelper.getStringList('favorites') ?? [];
    favoriteJsonImage.value = _prefsHelper.getStringList('favoritesJson') ?? [];
  }
}
