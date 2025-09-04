import 'package:flutter/material.dart';

import 'package:project_mvvm/res/componnets/round_button.dart';
import 'package:project_mvvm/util/routes/routes_name.dart';

// import 'package:project_mvvm/util/routes/routes_name.dart';
import 'package:project_mvvm/util/routes/utils.dart';
import 'package:project_mvvm/view/auth_view_model.dart';

import 'package:provider/provider.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<SignupView> {
  final ValueNotifier<bool> _obsecurepassword = ValueNotifier<bool>(false);
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  FocusNode emailFocusNode = FocusNode();
  FocusNode PasswordFocusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height * 1;
    final authViewModel = Provider.of<AuthViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: (Colors.blue[700]),
        title: const Center(
            child: Text(
          "Sign up",
          style: TextStyle(
              color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        )),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextFormField(
            controller: _emailController,
            focusNode: emailFocusNode,
            decoration: const InputDecoration(
                labelText: "Email",
                filled: true,
                hintText: "Email",
                prefixIcon: Icon(Icons.mail)),
            onFieldSubmitted: (valu) {
              Utils.fieldFocuschange(
                  context, emailFocusNode, PasswordFocusNode);
            },
          ),
          const SizedBox(
            height: 8,
          ),

          ValueListenableBuilder(
              valueListenable: _obsecurepassword,
              builder: (context, value, child) {
                return TextFormField(
                    controller: _passwordController,
                    focusNode: PasswordFocusNode,
                    obscureText: _obsecurepassword.value,
                    obscuringCharacter: "*",
                    decoration: InputDecoration(
                      filled: true,
                      hintText: "password",
                      labelText: "password",
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: InkWell(
                          onTap: () {
                            _obsecurepassword.value = !_obsecurepassword.value;
                          },
                          child: Icon(_obsecurepassword.value
                              ? Icons.visibility_off
                              : Icons.visibility)),
                    ));
              }),
          SizedBox(
            height: height * 0.095,
          ),
          RoundButton(
              title: "Sign up",
              loading: authViewModel.SignUpLoading,
              onPress: () {
                if (_emailController.text.isEmpty) {
                  Utils.flushBarErrorMessage(
                      "please enter your email", context);
                } else if (_passwordController.text.isEmpty) {
                  Utils.flushBarErrorMessage(
                      "please enter your password", context);
                } else if (_passwordController.text.length < 6) {
                  Utils.flushBarErrorMessage(
                      "please enter 6 digits password", context);
                } else {
                  Map data = {
                    "email": _emailController.text.toString(),
                    "password": _passwordController.text.toString()
                  };

                  authViewModel.signUpApi(data, context);
                  print("APi Hit");
                }
              }),
          SizedBox(
            height: 0.02,
          ),
          InkWell(
            onTap: () {
              Navigator.pushNamed(context, RoutesName.login);
            },
            child: Text("already have an account? login"),
          )

          //Center(
          //   child: Center(
          //       child: InkWell(
          //           onTap: () {
          //             // Utils.flushBarErrorMessage(
          //             //     'No Internet Connection', context);

          //             // Utils.toastMessage('No Internet Connection');

          //             // Navigator.pushNamed(context, RoutesName.home);
          //             // Navigator.push(context,
          //             //     MaterialPageRoute(builder: (contex) => HomeScreen()));
          //             Utils.snackBar("Net darssra neshte", context);
          //           },
          //           child: const Text(
          //             "Click",
          //             style: TextStyle(
          //                 color: Colors.black,
          //                 fontSize: 20,
          //                 fontWeight: FontWeight.bold),
          //           ))),
          // )
        ],
      ),
    );
  }
}
