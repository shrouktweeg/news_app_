import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_api/core/navigation/routes_name.dart';
import 'package:news_api/features/home_screen/cubit/home_screen_cubit.dart';
import 'package:news_api/features/home_screen/home_screen.dart';
import 'package:news_api/features/home_screen/models/articles_model.dart';
import 'package:news_api/features/search_screen/cubit/search_screen_cubit.dart';
import 'package:news_api/features/search_screen/search_items_screen.dart';

import '../../features/home_screen/item_details_screen.dart';

class OnGenerator{
  static final GoRouter routes=GoRouter(
    initialLocation:RoutesName.initial,
    routes: [
      GoRoute(path: RoutesName.initial,name:RoutesName.initial,builder: (context,state)=>BlocProvider(create: (context)=>HomeScreenCubit(),child: HomeScreen(),)),
      GoRoute(path: RoutesName.homeScreen,name: RoutesName.homeScreen,builder: (context,state)=>BlocProvider(create: (context)=>HomeScreenCubit(),child: HomeScreen())),
      GoRoute(path: RoutesName.searchScreenDetails,name: RoutesName.searchScreenDetails,builder: (context,state){
        String query=state.extra as String;
        return BlocProvider(create: (context)=>SearchScreenCubit(),child: SearchItemsScreen(query: query));
      }),
      GoRoute(path: RoutesName.articleDetails,name: RoutesName.articleDetails,builder: (context,state){
 Article article =state.extra as Article;
        return ItemDetailsScreen(articlesModel: article,);
  }
          ),
    ]
  );
}