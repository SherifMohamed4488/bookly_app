
import 'package:bookly_app_eleventh/Features/Home/Presentation/views/widgets/books_action.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/views/widgets/books_rating.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/views/widgets/custom_book_image.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/views/widgets/similar_books_section.dart';
import 'package:bookly_app_eleventh/Features/Home/Presentation/views/widgets/similar_list_view_books.dart';
import 'package:bookly_app_eleventh/core/Styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../Data/models/book_model/book_model.dart';
import 'books_details_section.dart';
import 'custom_book_details_app_bar.dart';

class BookDetailsViewBody extends StatelessWidget {
  const BookDetailsViewBody({required this.bookModel});

  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return  CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              children: [

                CustomBookDetailsAppBar(),
                BookDetailsSection(
                  book: bookModel,
                ),
                Expanded(child: const SizedBox(height: 50,)),

                SimilarBooksSection(),

                const SizedBox(height: 40,)
              ],
            ),
          ),
        )

      ],
    
    );
  }
}





