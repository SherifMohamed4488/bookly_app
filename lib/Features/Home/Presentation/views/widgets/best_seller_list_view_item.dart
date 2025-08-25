

import 'package:bookly_app_eleventh/Features/Home/Data/models/book_model/book_model.dart';
import 'package:bookly_app_eleventh/core/app_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../../../constants.dart';
import '../../../../../core/Styles.dart';
import 'books_rating.dart';

class BestSellerListViewItem extends StatelessWidget {
   BestSellerListViewItem({required this.bookModel});


  final BookModel bookModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        
        GoRouter.of(context).push(AppRouter.kBookDetailsView , extra: bookModel);
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          SizedBox(
            height: 125,
            child: AspectRatio(
              aspectRatio: 2.5/4 ,
              child: CachedNetworkImage(imageUrl: bookModel.volumeInfo.imageLinks!.thumbnail ?? " ")

            ),
          ),

          SizedBox(width: 30,),

          Expanded(
            child: Column(
            // mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [


                SizedBox(

                  width: MediaQuery.of(context).size.width*0.5,
                  child: Text(bookModel.volumeInfo.title!,
                    style: Styles.textStyle20.copyWith(fontFamily: kGtSectraFineFont),
                    maxLines: 2, ),
                ),

                const SizedBox(height: 3,),

                Text(bookModel.volumeInfo.authors![0] , style: Styles.textStyle14),

                const SizedBox(height: 3,),


                Row(
                  children: [

                    Text("Free " , style: Styles.textStyle20.copyWith(fontWeight: FontWeight.bold),),

                    Spacer(),

                    BooksRating(rating: bookModel.volumeInfo.averageRating ?? 0,

                    count: bookModel.volumeInfo.ratingsCount ?? 0),


                  ],
                )




              ],
            ),
          )
        ],
      ),
    );
  }
}



