import 'package:get/get.dart';
import '../models/news_model.dart';
import '../services/api_service.dart';

class NewsController extends GetxController {
  final ApiService apiService = ApiService();

  var newsList = <News>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    fetchAllNews();
    super.onInit();
  }

  void fetchAllNews() async {
    try {
      isLoading.value = true;
      final data = await apiService.fetchNews();
      newsList.value = data;
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void addNews(News news) async {
    try {
      await apiService.createNews(news);
      fetchAllNews();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  void editNews(int id, News news) async {
    try {
      await apiService.updateNews(id, news);
      fetchAllNews();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  void removeNews(String id) async {
    try {
      await apiService.deleteNews(id);
      fetchAllNews();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }
}