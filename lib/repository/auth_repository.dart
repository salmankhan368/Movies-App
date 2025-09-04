import 'package:project_mvvm/data/respononse/networks/BaseAPiServices.dart';
import 'package:project_mvvm/data/respononse/networks/netwokApiServices.dart';
import 'package:project_mvvm/res/app_url.dart';

class AuthRepository {
  final BaseApiServices _apiServices = Netwokapiservices();
  Future<dynamic> loginApi(dynamic data) async {
    try {
      dynamic response =
          await _apiServices.getPostAPiRespone(AppUrl.loginEndpoint, data);
      return response;
    } catch (e) {
      throw e;
    }
  }

  Future<dynamic> signUpApi(data) async {
    try {
      dynamic response =
          await _apiServices.getPostAPiRespone(AppUrl.SignUpEndPoint, data);
      return response;
    } catch (e) {
      throw e;
    }
  }
}
