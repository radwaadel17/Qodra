import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qodraapp/core/functions/splash_animation.dart';
import 'package:qodraapp/core/utlis/appImages.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody>
    with TickerProviderStateMixin {
  late final AnimationController logoController;
  late final Animation<Offset> logoAnimation;
  late final AnimationController textController;
  late final Animation<Offset> textAnimation;
  late final AnimationController textOpacityController;
  late final Animation<double> textOpacity;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _initAnimations();
    _startAnimations();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    logoController.dispose();
    textController.dispose();
    textOpacityController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SlideTransition(
              position: logoAnimation,
              child: SizedBox(
                height: 100.h,
                width: 100.w,
                child: Center(
                    child: Image.asset(
                  Assets.imagesLogoImage,
                  fit: BoxFit.contain,
                )),
              ),
            ),
            const SizedBox(
              width: 16,
            ),
            FadeTransition(
              opacity: textOpacity,
              child: SlideTransition(
                position: textAnimation,
                child: SvgPicture.asset(
                  Assets.imagesQodraLogoTxt,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        )
      ],
    );
  }

  //functions
  _initAnimations() {
    logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    logoAnimation =
        createSlideAnimation(logoController, const Offset(1, 0), Offset.zero);
    textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    textAnimation =
        createSlideAnimation(textController, const Offset(-1, 0), Offset.zero);
    textOpacityController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    textOpacity = createFadeAnimation(controller: textOpacityController);
  }

  _startAnimations() async {
    await logoController.forward();
    textController.forward();
    textOpacityController.forward();
  }
}
