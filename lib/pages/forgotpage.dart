import 'package:ascendas_tech_task/feauture/event/forgot_event.dart';
import 'package:ascendas_tech_task/feauture/state/forgot_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../core/repository/forgot_repo.dart';
import '../core/services/api_service.dart';
import '../core/services/forgot_api.dart';
import '../feauture/bloc/forgot_bloc.dart';
import 'loginpage.dart' show loginpage;

class forgotpage extends StatefulWidget {
  const forgotpage({super.key});

  @override
  State<forgotpage> createState() => _forgotpageState();
}

class _forgotpageState extends State<forgotpage> {

  final List<String> Forgot_names =[
    'Password',
    'Confirm Password',
  ];
  final List<String> Forgot_icons =[
    'assets/icons/material-symbols_lock-outline.svg',
    'assets/icons/lock.svg',
  ];
  final List<String> Forgot_label =[
    'Enter New Password',
    'Enter Confirm Password',
  ];

  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController confirmPasswordController = TextEditingController();

    final apiService = ApiService();
    final forgotApi = ForgotApi(apiService);
    final repo = ForgotRepository(forgotApi);
    final forgotBloc = ForgotBloc(repo);

    return BlocProvider(
      create: (_)=>forgotBloc,
      child: BlocListener<ForgotBloc,ForgotState>(
        listener: (context, state){
          if(state is ForgotOtpSent){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }else if(state is ForgotPasswordReset){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const loginpage()),);
          }else if (state is ForgotFailure) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.error)));
          }
        },
        child: SafeArea(child: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: Color(0xffffffff),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 82,bottom: 28),
                  child: Text('Forgot Password',style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 26,
                    fontFamily: 'assets/fonts/Poppins-Bold.ttf',
                  ),),
                ),
                SvgPicture.asset('assets/icons/Group .svg'),
              Padding(
                padding: const EdgeInsets.only(top: 30,left: 72),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Mail Id',style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      fontFamily: 'assets/fonts/Poppins-SemiBold.ttf',
                    ),)),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 53,right: 50),
                child: TextField(
                  decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[200],
                    hintText: 'Enter Your Mail Id',
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 11,top: 9,bottom: 8,right: 10),
                      child: Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: Color(0xffffffff),
                            borderRadius: BorderRadius.circular(100)
                          ),
                          child: SvgPicture.asset('assets/icons/id_icon.svg',height: 23,width: 23,)),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(26),
                      borderSide: BorderSide.none
                    )
                  ),
                ),
              ),
              SizedBox(height: 25,),
              GestureDetector(
                onTap: (){
                  forgotBloc.add(SendOtpPressed(emailController.text));
                },
                child: Container(
                  height: 50,
                  width: 138,
                  decoration: BoxDecoration(
                    color: Color(0xff2D3192),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Center(
                    child: Text('Send OTP',style: TextStyle(fontWeight: FontWeight.w700,
                      color: Color(0xffffffff),
                      fontSize: 16,
                      fontFamily: 'assets/fonts/Poppins-SemiBold.ttf',)),
                  ),
                ),
              ),
              SizedBox(height: 22,),
              ...List.generate(Forgot_names.length, (index){
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 64,),
                      child: Text(Forgot_names[index],style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        fontFamily: 'assets/fonts/Poppins-SemiBold.ttf',
                      ),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 48,right: 55),
                      child: TextField(
                        decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.grey[200],
                          hintText: Forgot_label[index],
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 11,top: 9,bottom: 8,right: 10),
                            child: Container(
                              height: 40,
                              width: 40,
                              decoration: BoxDecoration(
                                color: Color(0xffffffff),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: SvgPicture.asset(Forgot_icons[index],height: 24,width: 24,),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(26),
                            borderSide: BorderSide.none
                          )
                        ),
                      ),
                    ),
                  ],
                );
              }),
                SizedBox(height: 24,),
                GestureDetector(
                  onTap: (){
                    if(passwordController.text!=confirmPasswordController.text){
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text('Passwords do not match')));
                      return;
                    }
                    forgotBloc.add(ResetPasswordPressed(
                      email: emailController.text,
                      password: passwordController.text,
                    ));
                  },
                  child: Container(
                    height: 50,
                    width: 236,
                    decoration: BoxDecoration(
                      color: Color(0xff2D3192),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                      child: Text('Forgot Password',style:TextStyle(
                        color: Color(0xffffffff),
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        fontFamily: 'assets/fonts/Poppins-Bold.ttf',
                      ),),
                    ),
                  ),
                ),
                SizedBox(height: 18,),
                Center(
                  child: RichText(text: TextSpan(
                    text: 'Back To Login',style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w300,
                    fontFamily: 'assets/fonts/Poppins-Light.ttf',
                    color: Color(0xff000000),
                    decoration: TextDecoration.underline,
                  ),recognizer: TapGestureRecognizer()..onTap=(){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>const loginpage()));
                  },
                  ),selectionColor: Color(0xff2D3192),),
                ),
                SizedBox(height: 69,)
              ],
            ),
          ),)),
      ),
    );
  }
}
