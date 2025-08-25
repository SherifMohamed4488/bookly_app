

import 'package:bookly_app_eleventh/Features/Home/Presentation/view_models/newset_books_cubit/newset_books_cubit.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/view_models/newset_books_cubit/newset_books_states.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/views/widgets/best_seller_list_view_item.dart';
import 'package:bookly_app_eleventh/core/custom_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BestSellerListView extends StatelessWidget {
  const BestSellerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsetBooksCubit, NewsetBooksStates>(

      builder: (context , state){

    if(state is NewsetBooksSuccess){


     return ListView.builder(


          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: state.books.length,
          itemBuilder: (context , index){

            return Padding(
              padding: const EdgeInsets.only(left: 20 ,right: 20,bottom: 20),
              child:
               BestSellerListViewItem(bookModel: state.books[index],),
            );

          }
      );

        }else if (state is NewsetBooksFailure){

         return CustomErrorWidget(errMessage: state.errMessage,);
        } else {

             return Center(child: CircularProgressIndicator());
         }



      }

    );
  }
}