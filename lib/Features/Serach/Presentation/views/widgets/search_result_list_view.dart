
import 'package:flutter/material.dart';

import '../../../../Home/Presentation/views/widgets/best_seller_list_view_item.dart' show BestSellerListViewItem;

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return  ListView.builder(

    physics: BouncingScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: 10,
        itemBuilder: (context , index){

          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text("")
          );

        }
    );;
  }
}
