
import 'package:bookly_app_eleventh/Features/Home/Data/repos/home_repo.dart';
import 'package:bookly_app_eleventh/core/api_service.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../../core/utils/errors/failures.dart';
import '../models/book_model/book_model.dart';

class HomeRepoImpl implements HomeRepo {

  HomeRepoImpl(this.apiService);
  final ApiService apiService;
  @override
  Future<Either<Failure, List<BookModel>>> fetchNewsetBooks() async {
    try {
      var data = await apiService.get(endPoint: "?Filtering=free-ebooks&Sorting=newest&q=computer science");

      List<BookModel> books = [];

      for(var item in data['items']){

        books.add(BookModel.fromJson(item));

      }
      return right(books);

    }  catch (e) {
    if(e is DioException){
      return left(ServerFailure.fromDioError(e));



    }

    return left( ServerFailure(e.toString()));


    }
  }



  @override
  Future<Either<Failure, List<BookModel>>> fetchFeaturedBooks() async {

    try {
      var data = await apiService.get(endPoint: "?Filtering=free-ebooks&q=subject:Programming");

      List<BookModel> books = [];

      for(var item in data['items']){

        books.add(BookModel.fromJson(item));

      }
      return right(books);

    }  catch (e) {
      if(e is DioException){
        return left(ServerFailure.fromDioError(e));



      }

      return left( ServerFailure(e.toString()));


    }
    // TODO: implement fetchFeaturedBooks
    throw UnimplementedError();
  }

  Future<Either<Failure, List<BookModel>>> fetchSimilarBooks({required String category}) async {
    try {
      var data = await apiService.get(endPoint: "?Filtering=free-ebooks&Sorting=relevance&q=computer science");

      List<BookModel> books = [];

      for(var item in data['items']){

        books.add(BookModel.fromJson(item));

      }
      return right(books);

    }  catch (e) {
      if(e is DioException){
        return left(ServerFailure.fromDioError(e));



      }

      return left( ServerFailure(e.toString()));


    }
  }
}




