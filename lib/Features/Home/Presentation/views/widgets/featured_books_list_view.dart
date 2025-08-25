


import 'package:bookly_app_eleventh/Features/Home/Presentation/view_models/featured_books_cubit/featured_bboks_cubit.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/view_models/featured_books_cubit/featured_books_states.dart';
import 'package:bookly_app_eleventh/core/custom_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/app_router.dart';
import 'custom_book_image.dart';

class FeaturedBooksListView extends StatelessWidget {
  const FeaturedBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedBooksCubit, FeaturedBooksStates>(

      builder: (context,state) {
      if (state is FeaturedBooksSuccess) {
        return SizedBox(

            height: MediaQuery
                .of(context)
                .size
                .height * 0.3,
            child: ListView.builder(
              itemCount: state.books.length,
                physics: const BouncingScrollPhysics(),

                scrollDirection: Axis.horizontal,

                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: GestureDetector(
                      onTap: (){
                        GoRouter.of(context).push(AppRouter.kBookDetailsView , extra: state.books[index]);

                      },
                      child: CustomBookImage(circNum: 16,
                        imageUrl: state.books[index].volumeInfo.imageLinks!.thumbnail ?? " "),
                    ),
                  );
                }


            )

        );
      } else if (state is FeaturedBooksFailure) {
        return CustomErrorWidget(errMessage: state.errMessage);
      }else {
        return Center(child: CircularProgressIndicator());
      }

      }
    );
  }
}