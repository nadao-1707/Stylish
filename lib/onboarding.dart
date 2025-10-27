import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:stylish/login.dart';

class OnBoarding extends StatefulWidget {
  static const String routeName = "onboarding";
  const OnBoarding({super.key});

  @override
  OnBoardingState createState() => OnBoardingState();
}

class OnBoardingState extends State<OnBoarding> {
  int currentPage = 0;

  final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd(BuildContext context) {
    Navigator.pushReplacementNamed(context, Login.routeName);
  }

  Widget _buildImage(String assetName) {
    return Image.asset(
      'assets/images/$assetName.png',
      width: 300.w,
      height: 300.h,
    );
  }

  @override
  Widget build(BuildContext context) {
    TextStyle titleStyle = GoogleFonts.montserrat(
      fontWeight: FontWeight.w800,
      fontSize: 24.sp,
      color: Color(0xff000000),
    );

    TextStyle bodyStyle = GoogleFonts.montserrat(
      fontWeight: FontWeight.w600,
      fontSize: 14.sp,
      color: Color(0xffA8A8A9),
      letterSpacing: 0.02.w,
    );

    PageViewModel makePage(String image, String title) {
      return PageViewModel(
        title: "",
        bodyWidget: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 108.h),
            _buildImage(image),
            Text(title, style: titleStyle),
            Padding(
              padding: EdgeInsets.fromLTRB(16.0.w, 16.h, 16.0.h, 16.0.w),
              child: Text(
                textAlign: TextAlign.center,
                "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
                style: bodyStyle,
              ),
            ),
          ],
        ),
      );
    }

    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: Colors.white,
      allowImplicitScrolling: false,
      onChange: (value) {
        currentPage = value;
        setState(() {});
      },

      globalHeader: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0.w),
          child: Row(
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: (currentPage + 1).toString(),
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w600,
                        fontSize: 18.sp,
                        color: Color(0xff000000),
                      ),
                    ),
                    TextSpan(
                      text: "/3",
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w600,
                        fontSize: 18.sp,
                        color: Color(0xffA0A0A1),
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacementNamed(context, Login.routeName);
                },
                child: Text(
                  "skip",
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w600,
                    fontSize: 18.sp,
                    color: Color(0xff000000),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      pages: [
        makePage("onboarding1", "Choose Products"),
        makePage("onboarding2", "Make Payment"),
        makePage("onboarding3", "Get Your Order"),
      ],
      onSkip: () {},
      onDone: () => _onIntroEnd(context),
      showSkipButton: true,
      skipOrBackFlex: 0,
      nextFlex: 0,
      showBackButton: true,
      back: Text(
        "Prev",
        style: GoogleFonts.montserrat(
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
          color: Color(0xffC4C4C4),
        ),
      ),
      next: Text(
        "Next",
        style: GoogleFonts.montserrat(
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
          color: Color(0xffF83758),
        ),
      ),
      done: Text(
        "Get Started",
        style: GoogleFonts.montserrat(
          fontWeight: FontWeight.w600,
          fontSize: 16.sp,
          color: Color(0xffF83758),
        ),
      ),
      skip: Visibility(
        visible: false,
        maintainAnimation: true,
        maintainSize: true,
        maintainSemantics: true,
        maintainState: true,
        child: Text('Skip', style: TextStyle(fontWeight: FontWeight.w600)),
      ),
      curve: Curves.fastLinearToSlowEaseIn,
      controlsMargin: EdgeInsets.all(16.w),
      controlsPadding: kIsWeb
          ? EdgeInsets.all(12.0.w)
          : EdgeInsets.fromLTRB(8.0.w, 4.0.h, 8.0.h, 4.0.w),
      dotsDecorator: DotsDecorator(
        size: Size(10.0.w, 10.0.h),
        color: Color(0xFFBDBDBD),
        activeColor: Color(0xff17223B),
        activeSize: Size(40.0.w, 10.0.h),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(26.0.r)),
        ),
      ),
      dotsContainerDecorator: ShapeDecoration(
        color: Color(0xFFFFFFFF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0.r)),
        ),
      ),
    );
  }
}
