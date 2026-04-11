import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_api/features/search_screen/cubit/search_screen_state.dart';
import 'package:news_api/features/search_screen/search_api_repo/search_api_repo.dart';

class SearchScreenCubit extends Cubit<SearchScreenState>{
  SearchScreenCubit():super(SearchScreenInitialState());
  SearchApiRepo searchApiRepo=SearchApiRepo();
  Future<void> getSearchArticles({required String query}) async{
    emit(SearchScreenLoadingState());
    try {
      final response =await searchApiRepo.getSearchArticles(query: query);
      emit(SearchScreenSuccessState(articlesModel: response));

    } catch (e) {
      log(e.toString());
      emit(SearchScreenFailureState(error: e.toString()));
    }
  }


}