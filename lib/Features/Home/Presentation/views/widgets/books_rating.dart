import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart' show FontAwesomeIcons;

import '../../../../../core/Styles.dart';

class BooksRating extends StatelessWidget {
  BooksRating({this.mainAxisAlignment = MainAxisAlignment.start ,
    required this.rating , required this.count}  );

  MainAxisAlignment mainAxisAlignment;


  num rating ;

  int count ;

  @override
  Widget build(BuildContext context) {


    return Row(

      mainAxisAlignment: mainAxisAlignment,

      children: [
        Icon(FontAwesomeIcons.solidStar , color: Color(0xffFFDD4F), size: 14, ),
        const SizedBox(width: 6.3,),

         Text(rating.toString() ,style:Styles.textStyle16.copyWith(fontWeight: FontWeight.bold) ,),
        const SizedBox(width: 5,),

        Opacity(
            opacity: 0.5,
            child: Text("($count)" ,

              style:Styles.textStyle14.copyWith(fontWeight: FontWeight.w600) ,)),
      ],
    );
  }
}