import 'package:bookly_app_eleventh/Features/Home/Presentation/view_models/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/view_models/similar_books_cubit/similar_books_state.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/views/widgets/custom_book_image.dart';
import 'package:bookly_app_eleventh/core/custom_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimilarListViewBooks extends StatelessWidget {
  const SimilarListViewBooks({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<SimilarBooksCubit,SimilarBooksStates>(

      builder: (context , state){

       if(state is SimilarBooksSuccess){

         return SizedBox(

           height: MediaQuery.of(context).size.height * 0.15 ,
           child:ListView.builder(

             itemCount: state.books.length,
               physics: BouncingScrollPhysics(),

               scrollDirection: Axis.horizontal,

               itemBuilder: (context,index){

                 return Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 5),
                   child: CustomBookImage(circNum: 16,
                     imageUrl: state.books[index].volumeInfo.imageLinks?.thumbnail ?? " "
                   )
                 );
               }

           ) ,
         );
       } else if (state is SimilarBooksFailure){

         return CustomErrorWidget(errMessage: state.errMessage);
       }else {

         return CircularProgressIndicator();
       }

      },

    );;
  }
}


