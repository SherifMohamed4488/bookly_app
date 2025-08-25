
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../constants.dart' show kTestImg;

class CustomBookImage extends StatelessWidget {
  CustomBookImage({ required this.circNum , required this.imageUrl});


  final String imageUrl;

  double circNum;


  @override
  Widget build(BuildContext context) {

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 2.65/4 ,
          child: CachedNetworkImage(
              fit: BoxFit.fill,
              imageUrl: imageUrl,

            // placeholder: (context, url) => CircularProgressIndicator(),
            
            errorWidget: (context, url, error) => Icon(Icons.error),
          
          
          )    //   Container(
      //
      //     decoration: BoxDecoration(
      //       borderRadius: BorderRadius.circular(circNum),
      //       color:Colors.red ,
      //       image: DecorationImage(
      //           fit: BoxFit.fill,
      //           image: NetworkImage(imageUrl),
      //     ),
      //   ),
      //
      // )
      ),
    );
  }
}