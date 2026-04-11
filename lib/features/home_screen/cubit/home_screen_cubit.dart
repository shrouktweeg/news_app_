import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_api/features/home_screen/cubit/home_screen_state.dart';

import '../repo/head_line_api_repo.dart';

class HomeScreenCubit extends Cubit<HomeScreenState> {
  HomeScreenCubit():super(HomeScreenInitialState());
  HeadLineApiRepo headLineApiRepo=HeadLineApiRepo();

 Future<void> getTopHeadLineArticles() async{
   emit(HomeScreenLoadingState());
    try {
      final response =await headLineApiRepo.getTopHeadLineArticles();
      emit(HomeScreenSuccessState(articlesModel: response));

    } catch (e) {
      log(e.toString());
      emit(HomeScreenFailureState(error: e.toString()));
    }
  }

}