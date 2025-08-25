
import 'package:bookly_app_eleventh/core/Styles.dart';
import 'package:flutter/material.dart';

class CustomErrorWidget extends StatelessWidget {
   CustomErrorWidget({required this.errMessage});

  String errMessage ;

  @override
  Widget build(BuildContext context) {
    return Text( errMessage , style: Styles.textStyle18, textAlign: TextAlign.center,);

  }
}
