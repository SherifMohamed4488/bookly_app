

import 'package:bookly_app_eleventh/Features/Home/Presentation/views/widgets/similar_list_view_books.dart';
import 'package:flutter/cupertino.dart';

import '../../../../../core/Styles.dart';

class SimilarBooksSection extends StatelessWidget {
  const SimilarBooksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text("You can also like " , style: Styles.textStyle16.copyWith(

            fontWeight: FontWeight.w600
        ),),
        const SizedBox(height: 16,),
        SimilarListViewBooks(),
      ],
    );
  }
}