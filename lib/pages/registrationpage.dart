import 'package:ascendas_tech_task/feauture/bloc/captcha_bloc.dart';
import 'package:ascendas_tech_task/feauture/state/register_state.dart';
import 'package:ascendas_tech_task/pages/loginpage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/repository/register_repo.dart';
import '../core/services/api_service.dart';
import '../core/services/captcha_api.dart';
import '../core/services/registration_api.dart';
import '../feauture/bloc/register_bloc.dart';
import '../feauture/event/captcha_event.dart'
    hide RegistrationButtonPressed, RegistrationEvent;
import '../feauture/event/register_event.dart';
import '../feauture/state/captcha_state.dart';

class registeration_page extends StatefulWidget {
  const registeration_page({super.key});

  @override
  State<registeration_page> createState() => _registeration_pageState();
}

class _registeration_pageState extends State<registeration_page> {
  final TextEditingController businessController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController captchaController = TextEditingController();

  final List<String> list_icon = [
    'assets/icons/building.svg',
    'assets/icons/id_icon.svg',
    'assets/icons/ic_round-email.svg',
    'assets/icons/ic_round-phone.svg',
    'assets/icons/material-symbols_lock-outline.svg',
    'assets/icons/lock.svg',
  ];
  final List<String> list_name = [
    'Business Name',
    'Name',
    'Email',
    'Phone',
    'Password',
    'Confirm Password',
  ];
  final List<String> list_labelname = [
    'Enter Your Business Name',
    'Enter Your Name',
    'Enter Your Email',
    'Enter Your Phone Number',
    'Enter New Password',
    'Enter Confirm Password',
  ];
  late RegistrationBloc registrationBloc;

  @override
  void initState() {
    super.initState();
    final apiService = ApiService();
    final registrationApi = RegistrationApi(apiService);
    final repo = RegistrationRepository(registrationApi);
    registrationBloc = RegistrationBloc(repo, CaptchaApi(ApiService()));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => registrationBloc,
      child: BlocListener<RegistrationBloc, RegistrationState>(
        listener: (context, state) {
          if (state is RegistrationSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const loginpage()),
            );
          } else if (state is RegistrationFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error)));
          }
        },
        child: SafeArea(
          child: Scaffold(
            resizeToAvoidBottomInset: true,
            backgroundColor: Color(0xffffffff),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 100),
                    child: Center(
                      child: Text(
                        'Register',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 26,
                          fontFamily: 'assets/fonts/Poppins-Bold.ttf',
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 24, bottom: 20),
                    child: Center(
                      child: Image.asset('assets/images/register_image.png'),
                    ),
                  ),
                  ...List.generate(list_name.length, (index) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 71),
                          child: Text(
                            list_name[index],
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'assets/fonts/Poppins-SemiBold.ttf',
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 52, right: 51),
                          child: TextFormField(
                            controller: index == 0
                                ? businessController
                                : index == 1
                                ? nameController
                                : index == 2
                                ? emailController
                                : index == 3
                                ? phoneController
                                : index == 4
                                ? passwordController
                                : confirmPasswordController,
                            obscureText: index == 4 || index == 5,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.grey[200],
                              hintText: list_labelname[index],
                              // label: Padding(
                              //   padding: const EdgeInsets.only(left: 19),
                              //   child: Text(list_labelname[index],style: TextStyle(
                              //     fontSize: 14,
                              //     fontWeight: FontWeight.w300,
                              //     fontFamily: 'assets/fonts/Poppins-Light.ttf'
                              //   ),),
                              // ),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.only(
                                  left: 11,
                                  top: 9,
                                  bottom: 8,
                                  right: 19,
                                ),
                                child: Container(
                                  height: 40,
                                  width: 40,
                                  decoration: BoxDecoration(
                                    color: Color(0xffffffff),
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: SvgPicture.asset(
                                    list_icon[index],
                                    height: 24,
                                    width: 24,
                                  ),
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(26),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Email cannot be empty';
                              }
                              if (!RegExp(
                                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                              ).hasMatch(value)) {
                                return 'Enter a valid email';
                              }
                              return null; // no error
                            },
                          ),
                        ),
                      ],
                    );
                  }),
                  BlocBuilder<CaptchaBloc, CaptchaState>(
                    builder: (context, state) {
                      bool isLoading = state is CaptchaLoading;
                      String captchaImageUrl = '';
                      if (state is CaptchaLoaded) {
                        captchaImageUrl = state.captcha.imageUrl;
                      }
                      return Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 90, top: 20),
                            child: Container(
                              height: 40,
                              width: 196,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: captchaImageUrl.isNotEmpty
                                  ? Image.network(
                                      captchaImageUrl,
                                      fit: BoxFit.cover,
                                    )
                                  : Center(
                                      child: isLoading
                                          ? CircularProgressIndicator(
                                              strokeWidth: 2,
                                            )
                                          : Text('6 5 2 7 8 9',style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: 'assets/fonts/PrincessSofia-Regular.ttf',
                                      ),),
                                    ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 23, left: 25),
                            child: GestureDetector(
                              onTap: () {
                                context.read<CaptchaBloc>().add(FetchCaptcha());
                              },
                              child: Container(
                                height: 39,
                                width: 39,
                                decoration: BoxDecoration(
                                  color: Color(0xff2D3192),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: SvgPicture.asset(
                                  'assets/icons/loader.svg',
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 67, top: 2),
                        child: Text(
                          'Captcha',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'assets/fonts/Poppins-SemiBold.ttf',
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 51, right: 52),
                        child: TextFormField(
                          controller: captchaController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.grey[200],
                            hintText: 'Enter Captcha Code',
                            // label: Padding(
                            //   padding: const EdgeInsets.only(left: 19),
                            //   child: Text('Enter Captcha Code',style: TextStyle(
                            //       fontSize: 14,
                            //       fontWeight: FontWeight.w300,
                            //       fontFamily: 'assets/fonts/Poppins-Light.ttf'
                            //   ),),
                            // ),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(
                                left: 11,
                                top: 9,
                                bottom: 8,
                              ),
                              child: Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: Color(0xffffffff),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: SvgPicture.asset(
                                  'assets/icons/material-symbols_security-rounded.svg',
                                  height: 26,
                                  width: 26,
                                ),
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(26),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18),
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        registrationBloc.add(
                          RegistrationButtonPressed(
                            businessName: businessController.text,
                            name: nameController.text,
                            email: emailController.text,
                            phone: phoneController.text,
                            password: passwordController.text,
                            captcha: captchaController.text,
                          ),
                        );
                      },
                      child: Container(
                        width: 236,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Color(0xff2D3192),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text(
                            'Register',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              fontFamily: 'assets/fonts/Poppins-Bold.ttf',
                              color: Color(0xffffffff),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: 'Back To Login',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          fontFamily: 'assets/fonts/Poppins-Light.ttf',
                          color: Color(0xff000000),
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const loginpage(),
                              ),
                            );
                          },
                      ),
                      selectionColor: Color(0xff2D3192),
                    ),
                  ),
                  SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
