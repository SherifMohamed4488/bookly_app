

import 'package:bookly_app_eleventh/Features/Home/Presentation/views/home_view.dart';
import 'package:bookly_app_eleventh/Features/Splash/Presentation/views/widgets/sliding_text.dart';
import 'package:bookly_app_eleventh/core/app_router.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';

import '../../../../../constants.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody>  with SingleTickerProviderStateMixin{

  late AnimationController animationController ;
  late Animation<Offset> slidingAnimation ;

  void initState(){

    initSlidingAnimation();
    
    navigateToHome();

  }

 void dispose(){
    super.dispose();
    animationController.dispose();
 }

  @override
  Widget build(BuildContext context) {


    return Column(

      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,

      children: [



        Image.asset(kLogo),

        SizedBox(height: 4,),

        SlidingText(slidingAnimation: slidingAnimation),



      ],


    );
  }

  void initSlidingAnimation() {
    super.initState();
    animationController = AnimationController(vsync: this , duration: Duration(seconds: 1));

    slidingAnimation = Tween<Offset>(begin: Offset(0,10) , end: Offset.zero).animate(animationController);


    animationController.forward();


  }



  void navigateToHome() {
    Future.delayed(const Duration(seconds: 2) , (){

    //   Get.to(() => HomeView() ,
    //       transition : Transition.fade , duration: kTransitionDuration );
    //
      GoRouter.of(context).push(AppRouter.kHomeView);
    });
  }



}
