import 'package:ascendas_tech_task/core/repository/login_repo.dart';
import 'package:ascendas_tech_task/core/services/api_service.dart';
import 'package:ascendas_tech_task/core/services/login_api.dart';
import 'package:ascendas_tech_task/feauture/bloc/login_bloc.dart';
import 'package:ascendas_tech_task/feauture/event/login_event.dart';
import 'package:ascendas_tech_task/feauture/state/login_state.dart';
import 'package:ascendas_tech_task/pages/forgotpage.dart';
import 'package:ascendas_tech_task/pages/registrationpage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class loginpage extends StatefulWidget {
  const loginpage({super.key});

  @override
  State<loginpage> createState() => _loginpageState();
}

class _loginpageState extends State<loginpage> {
final TextEditingController emailController =TextEditingController();
final TextEditingController passwordController = TextEditingController();

late LoginBloc loginBloc;

  final List<String> login_text =[
    'Mail Id',
    'Password',
  ];
  final List<String> login_icon =[
    'assets/icons/id_icon.svg',
    'assets/icons/lock.svg',
  ];
  final List<String> login_label =[
    'Enter Your Mail Id',
    'Enter Your Password',
  ];
  @override
  void initState(){
    super.initState();
    final apiService=ApiService();
    final loginapi=LoginApi(apiService);
    final repo = LoginRepository(loginapi);
    loginBloc=LoginBloc(loginRepository: repo);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LoginBloc>.value(
      value: loginBloc,
      child: SafeArea(child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Color(0xffffffff),
        body: BlocListener<LoginBloc,LoginState>(
          listener: (context, state){
            if(state is LoginSuccess){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Login Success! Token:${state.token}'))
              );
            }else if(state is LoginFailure){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error))
              );
            }
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 116),
                child: Text('Login',style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'assets/fonts/Poppins-Bold.ttf',
                ),),
              ),
              Center(child: SvgPicture.asset('assets/icons/login_svg.svg')),
              ...List.generate(login_text.length, (index){
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 70),
                      child: Text(login_text[index],style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'assets/fonts/Poppins-SemiBold.ttf',
                      ),),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 51,right: 52),
                      child: TextFormField(
                        controller: index==0?emailController:passwordController,
                        obscureText: index == 1,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.grey[200],
                          hintText:login_label[index] ,
                          // label: Padding(
                          //   padding: const EdgeInsets.only(left: 19),
                          //   child: Text(login_label[index],style: TextStyle(
                          //     fontSize: 14,
                          //     fontWeight: FontWeight.w300,
                          //     fontFamily: 'assets/fonts/Poppins-Light.ttf',
                          //   )),
                          // ),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 11,top: 9,bottom: 8,right: 19),
                            child: Container(
                              height: 40,
                              width: 40,
                              decoration: BoxDecoration(
                                color: Color(0xffffffff),
                                borderRadius: BorderRadius.circular(100)
                              ),
                              child: SvgPicture.asset(login_icon[index],height: 23,width: 23,),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius:BorderRadius.circular(26),
                            borderSide: BorderSide.none
                          )
                        ),
                      ),
                    )
                  ],
                );
              }),
              Padding(
                padding: const EdgeInsets.only(left: 225,right: 74,bottom: 78),
                child: RichText(text: TextSpan(
                  text: 'Forgot Password?',style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  fontFamily: 'assets/fonts/Poppins-Light.ttf',
                  color: Color(0xff000000),
                  decoration: TextDecoration.underline,
                ),recognizer: TapGestureRecognizer()..onTap=(){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>const forgotpage()));
                },
                ),selectionColor: Color(0xff2D3192),),
              ),
              GestureDetector(
                onTap: (){
                  context.read<LoginBloc>().add(LoginButtonPressed(email: emailController.text, password: passwordController.text));
                },
                child: Container(
                  height: 50,
                  width: 236,
                  decoration: BoxDecoration(
                    color: Color(0xff2D3192),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Center(child: Text('Login',style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'assets/fonts/Poppins-Bold.ttf',
                    color: Color(0xffffffff)
                  )),),
                ),
              ),
              SizedBox(height: 5,),
              Center(child: Text('or')),
              SizedBox(height: 5,),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>const registeration_page()));
                },
                child: Container(
                  height: 50,
                  width: 236,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: Color(0xff2D3192),
                      width: 3
                    )
                  ),
                  child: Center(child: Text('Register',style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'assets/fonts/Poppins-Bold.ttf',
                      color: Color(0xff2D3192),
                  ),),),
                ),
              )
            ],
          ),
        ),
      )),
    );
  }
}
