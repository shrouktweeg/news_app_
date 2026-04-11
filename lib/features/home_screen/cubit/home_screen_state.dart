import '../models/articles_model.dart';

abstract class HomeScreenState {}
class HomeScreenInitialState extends HomeScreenState{}
class HomeScreenLoadingState extends HomeScreenState{}
class HomeScreenSuccessState extends HomeScreenState{
  final ArticlesModel articlesModel;

  HomeScreenSuccessState({required this.articlesModel});
}
class HomeScreenFailureState extends HomeScreenState{
  final String error;

  HomeScreenFailureState({required this.error});
}