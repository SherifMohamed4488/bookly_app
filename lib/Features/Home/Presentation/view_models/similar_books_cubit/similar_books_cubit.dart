import 'package:bloc/bloc.dart';
import 'package:bookly_app_eleventh/Features/Home/Data/repos/home_repo.dart';


import 'package:bookly_app_eleventh/Features/Home/Presentation/view_models/featured_books_cubit/featured_books_states.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/view_models/similar_books_cubit/similar_books_state.dart';

class SimilarBooksCubit extends Cubit<SimilarBooksStates>{

  SimilarBooksCubit (this.homeRepo) : super (SimilarBooksInitial());

  final HomeRepo homeRepo;

  Future<void> fetchSimilarbooks ({required String category}) async{

    emit(SimilarBooksLoading());
    var result = await homeRepo.fetchSimilarBooks(category: category);

    result.fold((failure){

      emit(SimilarBooksFailure(failure.errmessage));
    },(books) {

      emit(SimilarBooksSuccess(books));
    });
  }
}