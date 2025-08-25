

import 'package:bookly_app_eleventh/Features/Serach/Presentation/views/widgets/search_result_list_view.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../../core/Styles.dart';
import 'custom_search_text_feild.dart' show CustomTextFeild;

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          CustomTextFeild(),
          SizedBox(height: 15,),
          Text("Search Results" , style: Styles.textStyle18,),
          SizedBox(height: 15,),
          Expanded(child: SearchResultListView())

        ],
      ),
    );
  }
}

