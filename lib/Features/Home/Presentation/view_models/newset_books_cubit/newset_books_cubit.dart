import 'package:bloc/bloc.dart';
import 'package:bookly_app_eleventh/Features/Home/Data/repos/home_repo.dart';

import 'package:bookly_app_eleventh/Features/Home/Presentation/view_models/featured_books_cubit/featured_books_states.dart';
import 'package:dartz/dartz.dart';

import 'newset_books_states.dart';

class NewsetBooksCubit extends Cubit<NewsetBooksStates>{

  NewsetBooksCubit (this.homeRepo) : super (NewsetBooksInitial());

  final HomeRepo homeRepo;

  Future<void> fetchNewsBooks () async{

    emit(NewsetBooksLoading());
    var result = await homeRepo.fetchNewsetBooks();

    result.fold((failure){

      emit(NewsetBooksFailure(failure.errmessage));
    },(books) {

      emit(NewsetBooksSuccess(books));
    });
  }
}

