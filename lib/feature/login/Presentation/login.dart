import 'dart:developer';

import 'package:bee_chem/core/Constants/Appcolors.dart';
import 'package:bee_chem/core/Widget/Widgets.dart';
import 'package:bee_chem/core/Widget/extensions/MediaQueryExtension.dart';
import 'package:bee_chem/core/Widget/extensions/SizedboxExtension.dart';
import 'package:bee_chem/core/Widget/login_Textfield.dart';
import 'package:bee_chem/feature/Homepage/Presentation/hompage.dart';
import 'package:bee_chem/feature/login/Presentation/Bloc/login/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginState();
}

class _LoginState extends State<Loginpage> {
  TextEditingController email = TextEditingController(
    text: "nanesh.g3interactive@gmail.com",
  );
  TextEditingController password = TextEditingController(text: "12345678");
  bool Ischecked = false;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginBloc, LoginState>(
      listener: (context, state) {
        print("state.isfailure ${state.isfailure}");
        print("state.loading ${state.isloading}");
        print("state.success ${state.issuceess}");
        if (state.issuceess == true) {
          log("----Loginpage Success---");
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Hompage()),
          );
        }

        if (state.isfailure == true) {
          log(state.errormsg);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Appcolors.backgroundColor,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  children: [
                    Image.asset('assets/images/frame_1.png'),
                    Positioned(
                      top: context.screenHeight * 0.08,
                      left: context.screenHeight * 0.18,
                      child: Image.asset(
                        'assets/images/bee.png',
                        fit: BoxFit.scaleDown,
                        height: 200,
                        width: 100,
                      ),
                    ),

                    Positioned(
                      top: context.screenHeight * 0.25,
                      left: context.screenWidth * 0.30,
                      child: Text(
                        "BEE CHEM",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          color: Appcolors.TextFontColor,

                          fontSize: 35,
                        ),
                      ),
                    ),
                  ],
                ),
                50.h,

                CommonText(
                  "Welcome Back!",
                  GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: Appcolors.TextFontColor,
                    fontSize: 36,
                  ),
                ),
                CommonText(
                  "Loginpage to your account",
                  GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                    color: Colors.blueGrey,
                    fontSize: 15,
                  ),
                ),
                50.h,

                Stack(
                  children: [
                    Positioned(
                      child: LoginTextfield(
                        controller: email,
                        label: "           Email address",
                      ),
                    ),
                    Positioned(
                      left: context.screenWidth * 0.02,
                      child: CircularIcons(
                        Icons.email_outlined,
                        Colors.white,
                        65.0,
                        65.0,
                      ),
                    ),
                  ],
                ),
                Stack(
                  children: [
                    LoginTextfield(
                      controller: password,
                      label: "           Password",
                    ),
                    Positioned(
                      child: CircularIcons(
                        Icons.lock_outline,
                        Colors.white,
                        65.0,
                        65.0,
                      ),
                    ),
                  ],
                ),
                5.h,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Checkbox(value: Ischecked, onChanged: (value) {}),
                        CommonText(
                          "Remember me",
                          GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            color: Colors.blueGrey,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),

                    CommonText(
                      "FORGOT PASSWORD?",
                      GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
                20.h,

                (state.isloading == true)
                    ? Center(child: CircularProgressIndicator())
                    : circularButton("LOGIN", () {
                        context.read<LoginBloc>().add(
                          LoginEvent.login({
                            "email": email.text,
                            "password": password.text,
                            "mob_user": "1",
                          }),
                        );
                        
                      }),
                20.h,
                Row(
                  children: [
                    Expanded(child: Divider(thickness: 2.0)),
                    CommonText(
                      "OR",
                      GoogleFonts.poppins(
                        fontWeight: FontWeight.w700,
                        color: Appcolors.TextFontColor,
                        fontSize: 18,
                      ),
                    ),
                    Expanded(child: Divider(thickness: 2.0)),
                  ],
                ),
                10.h,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    60.w,
                    CommonText(
                      "Don't have account ?",
                      GoogleFonts.poppins(
                        fontWeight: FontWeight.w500,
                        color: Appcolors.TextFontColor,
                        fontSize: 15,
                      ),
                    ),
                    10.w,
                    CommonText(
                      "REGISTER",
                      GoogleFonts.poppins(
                        fontWeight: FontWeight.w800,
                        color: Colors.amberAccent,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
