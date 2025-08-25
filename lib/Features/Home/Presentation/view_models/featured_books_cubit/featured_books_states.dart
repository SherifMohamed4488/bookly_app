import 'package:equatable/equatable.dart';

import '../../../Data/models/book_model/book_model.dart';

class FeaturedBooksStates extends Equatable {

  List <Object> get props => [];
}

class FeaturedBooksInitial extends FeaturedBooksStates{}
class FeaturedBooksLoading extends FeaturedBooksStates{}

class FeaturedBooksSuccess extends FeaturedBooksStates{

  FeaturedBooksSuccess(this.books);

  List<BookModel> books;

}
class FeaturedBooksFailure extends FeaturedBooksStates{

  FeaturedBooksFailure(this.errMessage);

  String errMessage;

}
