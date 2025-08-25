import 'package:bookly_app_eleventh/Features/Home/Data/repos/home_repo_impl.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/view_models/featured_books_cubit/featured_bboks_cubit.dart';
import 'package:bookly_app_eleventh/constants.dart';
import 'package:bookly_app_eleventh/core/api_service.dart';
import 'package:bookly_app_eleventh/core/app_router.dart';
import 'package:bookly_app_eleventh/core/service_locator.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:bloc/bloc.dart';

import 'Features/Home/Presentation/view_models/newset_books_cubit/newset_books_cubit.dart';
import 'package:bookly_app_eleventh/Features/Home/Data/repos/home_repo_impl.dart';

void main() {
  setupServiceLocator();
  runApp(const BooklyApp());
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return  MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FeaturedBooksCubit(getIt.get<HomeRepoImpl>())..fetchFeatureBooks(),
        ),
        BlocProvider(
          create: (context) => NewsetBooksCubit(getIt.get<HomeRepoImpl>())..fetchNewsBooks(),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: kPrimaryColor,
          textTheme: GoogleFonts.montserratTextTheme(
            ThemeData.dark().textTheme,
          ),
        ),
      ),
    );
  }
}

