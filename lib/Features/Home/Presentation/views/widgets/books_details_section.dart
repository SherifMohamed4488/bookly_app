import 'package:bookly_app_eleventh/Features/Home/Data/models/book_model/book_model.dart';
import 'package:flutter/material.dart';

import '../../../../../core/Styles.dart';
import 'books_action.dart';
import 'books_rating.dart';
import 'custom_book_image.dart' show CustomBookImage;

class BookDetailsSection extends StatelessWidget {
  const BookDetailsSection({required this.book});


  final BookModel book ;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: width * 0.19 ),
          child: CustomBookImage(circNum: 32,

            imageUrl: book.volumeInfo.imageLinks?.thumbnail ?? " ",),
        ),
        const SizedBox(height: 43,),
        Text(book.volumeInfo.title! ,


          textAlign: TextAlign.center,
          style: Styles.textStyle30.copyWith(fontWeight: FontWeight.w800),),
        // const SizedBox(height: 2,),

        Opacity(
            opacity: 0.7,
            child:
            Text(book.volumeInfo.authors![0] ,
              style: Styles.textStyle18.copyWith(fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.italic),

            textAlign: TextAlign.center,
            )
        ),
        const SizedBox(height: 16,),

        BooksRating(mainAxisAlignment: MainAxisAlignment.center,
        rating: book.volumeInfo.averageRating ?? 0,
          count: book.volumeInfo.ratingsCount ?? 0,),
        const SizedBox(height: 37,),
        BooksAction(bookModel: book,),
      ],
    );
  }
}
