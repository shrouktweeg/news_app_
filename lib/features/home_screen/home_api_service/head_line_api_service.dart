import 'dart:developer';

import 'package:news_api/core/constants/constants.dart';
import 'package:news_api/core/networking/api_end_points.dart';
import 'package:news_api/core/networking/api_helper.dart';
import 'package:news_api/features/home_screen/models/articles_model.dart';

class HeadLineApiService {
  getTopHeadLineArticles() async {
    try {
      final response = await ApiHelper.getRequest(
        endPoint: ApiEndPoints.topHeadLinesApi,
        query: {"country": "us", "apiKey": Constants.apiKey},
      );
      if (response.statusCode == 200) {
        ArticlesModel topHeadLinesModel = ArticlesModel.fromJson(
          response.data,
        );
        log(topHeadLinesModel.totalResults.toString());
        return topHeadLinesModel;
      }
    } catch (e) {
      log(e.toString());
      return Future.error(e.toString());
    }
  }
}
