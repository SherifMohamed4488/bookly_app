import 'package:equatable/equatable.dart';

import '../../../Data/models/book_model/book_model.dart';

class NewsetBooksStates extends Equatable {

  List <Object> get props => [];
}

class NewsetBooksInitial extends NewsetBooksStates{}
class NewsetBooksLoading extends NewsetBooksStates{}

class NewsetBooksSuccess extends NewsetBooksStates{

  NewsetBooksSuccess(this.books);

  List<BookModel> books;

}
class NewsetBooksFailure extends NewsetBooksStates{

   NewsetBooksFailure(this.errMessage);

  final String errMessage;

}
