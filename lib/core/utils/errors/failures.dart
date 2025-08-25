import 'package:dio/dio.dart';

abstract class Failure{

  final String errmessage ;

  Failure(this.errmessage);
}

class ServerFailure extends Failure{
  ServerFailure(super.errmessage);


  factory ServerFailure.fromDioError(DioException dioError){

    switch(dioError.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure("Connection timeout with api server");


      case DioExceptionType.sendTimeout:
        return ServerFailure("Send timeout with api server");


      case DioExceptionType.receiveTimeout:
        return ServerFailure("Recieve timeout with api server");


      case DioExceptionType.badCertificate:
        return ServerFailure("there was a bad certificate ");


      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
            dioError.response!.statusCode!, dioError.response!.data);

      case DioExceptionType.cancel:
        return ServerFailure("request was canceled");

      case DioExceptionType.connectionError:
        return ServerFailure("ther was a connnection error");


      case DioExceptionType.unknown:
        if (dioError.message!.contains("SocketExcepition")) {
          return ServerFailure("no internet connection");
        }
        return ServerFailure("unexpexcted error , try again");

      default :
        return ServerFailure("Oops there was an error please try again");
    }
  }

  factory ServerFailure.fromResponse(int? statusCode , dynamic response){

    if(statusCode == 400 || statusCode == 401 ||statusCode == 403){
      
      return ServerFailure(response['error']['message']);


    }else if(statusCode == 404){
      return ServerFailure("Not found, try again later");


    }else if (statusCode == 500){

      return ServerFailure("Internal server error , try again later");

    }else{
      return ServerFailure("Oops there was an error please try again");

    }



  }

}