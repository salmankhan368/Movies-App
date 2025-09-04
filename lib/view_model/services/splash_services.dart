import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:project_mvvm/model/user_model.dart';
import 'package:project_mvvm/util/routes/routes_name.dart';
import 'package:project_mvvm/view_model/user_view_model.dart';

class SplashServices {
  Future<UserModel> getUserdate() => UserViewModel().getUser();
  void checkAuthentication(BuildContext context) async {
    getUserdate().then((value) async {
      print(value.token);
      if (value.token == 'null' || value.token == '') {
        await Future.delayed(Duration(seconds: 3));
        Navigator.pushNamed(context, RoutesName.home);
      } else {
        Navigator.pushNamed(context, RoutesName.login);
        await Future.delayed(Duration(seconds: 3));
      }
    }).onError((error, sackTrace) {
      if (kDebugMode) {
        print(error.toString());
      }
    });
  }
}
