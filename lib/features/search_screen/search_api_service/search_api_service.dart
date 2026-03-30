import 'dart:developer';

import 'package:news_api/features/home_screen/models/articles_model.dart';

import '../../../core/constants/constants.dart';
import '../../../core/networking/api_end_points.dart';
import '../../../core/networking/api_helper.dart';

class SearchApiService {
  getSearchArticles({required String query}) async {
    try {
      final response = await ApiHelper.getRequest(
        endPoint: ApiEndPoints.searchEndpoint,
        query: {"q": query, "apiKey": Constants.apiKey,'language':Constants.language},
      );
      if (response.statusCode == 200) {
        ArticlesModel searchArticlesModel = ArticlesModel.fromJson(
          response.data,
        );
        log(searchArticlesModel.totalResults.toString());
        return searchArticlesModel;
      }
    } catch (e) {
      log(e.toString());
      return Future.error(e.toString());
    }
  }
}
