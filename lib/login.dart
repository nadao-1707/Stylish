// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Login extends StatelessWidget {
  static const String routeName = "login";
  Login({super.key});

  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(32.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Welcome",
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.bold,
                  fontSize: 36.sp,
                  color: Colors.black,
                ),
              ),
              Text(
                "Back!",
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.bold,
                  fontSize: 36.sp,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 36.h),
              Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Color(0xffF3F3F3),
                        prefixIcon: Icon(
                          Icons.person_2_rounded,
                          color: Color(0xff626262),
                        ),
                        hintText: "Username or Email",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(width: 1.w),
                        ),
                      ),
                    ),
                    SizedBox(height: 32.h),
                    TextFormField(
                      controller: passwordController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Color(0xffF3F3F3),
                        prefixIcon: Icon(Icons.lock, color: Color(0xff626262)),
                        hintText: "Password",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(width: 1.w),
                        ),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Align(
                      alignment: AlignmentDirectional.topEnd,
                      child: Text(
                        "Forget Password",
                        style: GoogleFonts.montserrat(
                          fontSize: 12,
                          color: Color(0xffF83758),
                        ),
                      ),
                    ),
                    SizedBox(height: 52.h),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xffF83758),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(4.r),
                        ),
                      ),
                      onPressed: () {},
                      child: Padding(
                        padding: EdgeInsets.all(14.0.w),
                        child: Text(
                          "Login",
                          style: GoogleFonts.montserrat(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 20.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 72.h),
                    Center(
                      child: Text(
                        "- OR Continue with -",
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w500,
                          fontSize: 12.sp,
                          color: Color(0xff575757)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    Row(
                      children: [
                        CircleAvatar(),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
