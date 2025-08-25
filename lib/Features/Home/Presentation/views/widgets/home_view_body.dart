


import 'package:bookly_app_eleventh/constants.dart';
import 'package:bookly_app_eleventh/core/Styles.dart';
import 'package:flutter/material.dart';

import 'best_seller_list_view.dart';
import 'best_seller_list_view_item.dart';
import 'custom_app_bar.dart';
import 'custom_book_image.dart';
import 'featured_books_list_view.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {

    return CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [

        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              CustomAppBar(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: FeaturedBooksListView(),
              ),
              SizedBox(height: 50,),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text("Best Seller" , style: Styles.textStyle18,),
              ),

              SizedBox(height: 20,),
            ],
          ) ,
        ),

        SliverFillRemaining(
          child: BestSellerListView(),

        )
      ],
    );

  }
}











