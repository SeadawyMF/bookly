
import 'package:Bookly/Features/Splash/presentation/widget/SplashText.dart';
import 'package:Bookly/core/ultis/app_router.dart';
import 'package:Bookly/core/ultis/assets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashViewbody extends StatefulWidget {
  const SplashViewbody({super.key});

  @override
  State<SplashViewbody> createState() => _SplashViewbodyState();
}

class _SplashViewbodyState extends State<SplashViewbody>
    with TickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> slidingAnimation;

  @override
  void initState() {
    super.initState();
    initSlideAnimation();
    NavigatToHome();
  }

  dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.asset(AssetsData.Logo),
        const SizedBox(height: 10),
        SlideText(slidingAnimation: slidingAnimation),
      ],
    );
  }

  void initSlideAnimation() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    slidingAnimation = Tween<Offset>(
      begin: Offset(0, 2),
      end: Offset.zero,
    ).animate(animationController);
    animationController.forward();
    slidingAnimation.addListener(() {
      setState(() {});
    });
  }

  void NavigatToHome() {
     Future.delayed(const Duration(seconds: 2), () {
    //   Get.to(
    //     () => Homeview(),
    //     transition: Transition.fade,
    //     duration: KTransitionDuration,
    //   );
      GoRouter.of(context).push(AppRouter.KHomeView);
    });
  }
}
