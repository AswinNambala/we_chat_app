import 'dart:developer';

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:we_chat_app/presentation/widgets/my_button.dart';
import 'package:we_chat_app/presentation/widgets/my_loading.dart';
import 'package:we_chat_app/presentation/widgets/my_snack_bar.dart';
import 'package:we_chat_app/presentation/widgets/my_text_feild.dart';
import 'package:we_chat_app/presentation/page/register_page.dart';
import 'package:we_chat_app/business/service/auth/auth_services.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();

  void loginProcess(BuildContext context) async {
    var auth = AuthService();
    try {
      await auth.signInWithEmailAndPassword(
          emailCtrl.text.trim(), passwordCtrl.text.trim());
      // ignore: use_build_context_synchronously
      showLoading(context);
      log('login completed');
      // ignore: use_build_context_synchronously
      Navigator.pop(context);
    } catch (e) {
      // ignore: use_build_context_synchronously
      showAwesomeSnackBar(context,
          title: 'Login Error',
          message: 'Please re-check the password and email',
          colorType: ContentType.failure);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: LayoutBuilder(builder: (context, constraint) {
          return SizedBox(
            width: double.infinity,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Theme.of(context).colorScheme.surfaceContainer),
                    child: Icon(
                      Icons.chat_outlined,
                      color: Theme.of(context).colorScheme.tertiary,
                      size: 40,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'Welcome Back',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 32,
                        color: Theme.of(context).textTheme.bodyLarge!.color),
                  ),
                  Text(
                    'Sign in to continue your chat',
                    style: TextStyle(
                        color: Theme.of(context).textTheme.titleMedium!.color),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  AllTextFormField(
                    obscureText: false,
                    controller: emailCtrl,
                    hint: 'Email ID',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      String pattern =
                          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+";
                      RegExp regExp = RegExp(pattern);
                      if (!regExp.hasMatch(value)) {
                        return 'Please enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  AllTextFormField(
                    obscureText: true,
                    controller: passwordCtrl,
                    hint: 'Enter Password',
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  LiquidSaveButton(
                    buttonText: 'Login',
                    voidFunction: () {
                      if (emailCtrl.text.isEmpty && passwordCtrl.text.isEmpty) {
                        showAwesomeSnackBar(context,
                            title: 'No Text',
                            message: 'Please fill the fields with details',
                            colorType: ContentType.warning);
                      } else {
                        loginProcess(context);
                      }
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Not a member ?'),
                      const SizedBox(
                        width: 5,
                      ),
                      GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (ctx) => const RegisterPage()));
                          },
                          child: const Text(
                            'Register Now',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ))
                    ],
                  )
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  void showLoading(BuildContext context) {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (_) {
          return Center(
            child: myLoadingScreen(context),
          );
        });
  }

  @override
  void dispose() {
    super.dispose();
    emailCtrl.dispose();
    passwordCtrl.dispose();
  }
}
