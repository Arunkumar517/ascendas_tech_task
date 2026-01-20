import 'package:ascendas_tech_task/pages/loginpage.dart';
import 'package:ascendas_tech_task/pages/registrationpage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class splash_screen extends StatefulWidget {
  const splash_screen({super.key});

  @override
  State<splash_screen> createState() => _splash_screenState();
}

class _splash_screenState extends State<splash_screen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const loginpage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xffffffff),
        body: Padding(
          padding: const EdgeInsets.only(top: 349),
          child: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/logo.png'),
                    Text('Developed by TeksInfo'),
                    SvgPicture.asset('assets/icons/verify_background.svg'),
                  ],
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(bottom: 29),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Powerd by'),
              Padding(
                padding: const EdgeInsets.only(left: 6),
                child: SvgPicture.asset('assets/icons/ecfile.svg'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
