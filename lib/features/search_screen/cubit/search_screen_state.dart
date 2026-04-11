
import '../../home_screen/models/articles_model.dart';

abstract class SearchScreenState {}
class SearchScreenInitialState extends SearchScreenState{}
class SearchScreenLoadingState extends SearchScreenState{}
class SearchScreenSuccessState extends SearchScreenState{
  final ArticlesModel articlesModel;

  SearchScreenSuccessState({required this.articlesModel});
}
class SearchScreenFailureState extends SearchScreenState{
  final String error;

  SearchScreenFailureState({required this.error});
}