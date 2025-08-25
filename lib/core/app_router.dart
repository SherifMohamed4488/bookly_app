

import 'package:bookly_app_eleventh/Features/Home/Data/models/book_model/book_model.dart';
import 'package:bookly_app_eleventh/Features/Home/Data/repos/home_repo_impl.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/view_models/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/views/book_details_view.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/views/home_view.dart';
import 'package:bookly_app_eleventh/Features/Serach/Presentation/views/search_view.dart';
import 'package:bookly_app_eleventh/core/service_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../Features/Splash/Presentation/views/splash_view.dart';

abstract class AppRouter{

  static const kHomeView = '/homeView';
  static const kBookDetailsView = '/bookDetailsView';
  static const kSearchView = '/searchView';


  static final router = GoRouter(

    routes: [

      GoRoute(
        path: '/',
        builder: (context, state) => SplashView(),
      ),

      GoRoute(
        path: kHomeView,
        builder: (context, state) => HomeView(),
      ),

      GoRoute(
        path: kBookDetailsView,
        builder: (context, state) => BlocProvider(
             
            create:  (context) => SimilarBooksCubit(getIt.get<HomeRepoImpl>()),
            child: BookDetailsView(bookModel: state.extra as BookModel,)

        ),
      ),

      GoRoute(
        path: kSearchView,
        builder: (context, state) => SearchView(),
      ),

    ],
  );


}