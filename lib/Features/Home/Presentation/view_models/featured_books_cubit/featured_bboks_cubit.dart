import 'package:bloc/bloc.dart';
import 'package:bookly_app_eleventh/Features/Home/Data/repos/home_repo.dart';


import 'package:bookly_app_eleventh/Features/Home/Presentation/view_models/featured_books_cubit/featured_books_states.dart';

class FeaturedBooksCubit extends Cubit<FeaturedBooksStates>{

  FeaturedBooksCubit (this.homeRepo) : super (FeaturedBooksInitial());

  final HomeRepo homeRepo;

  Future<void> fetchFeatureBooks () async{

    emit(FeaturedBooksLoading());
    var result = await homeRepo.fetchFeaturedBooks();

    result.fold((failure){

      emit(FeaturedBooksFailure(failure.errmessage));
    },(books) {

      emit(FeaturedBooksSuccess(books));
    });
  }
}