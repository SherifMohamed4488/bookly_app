import 'package:equatable/equatable.dart';

import '../../../Data/models/book_model/book_model.dart';

class SimilarBooksStates extends Equatable {

  List <Object> get props => [];
}

class SimilarBooksInitial extends SimilarBooksStates{}
class SimilarBooksLoading extends SimilarBooksStates{}

class SimilarBooksSuccess extends SimilarBooksStates{

  SimilarBooksSuccess(this.books);

  List<BookModel> books;

}
class SimilarBooksFailure extends SimilarBooksStates{

  SimilarBooksFailure(this.errMessage);

  String errMessage;

}
