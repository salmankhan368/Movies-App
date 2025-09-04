import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';

import 'package:project_mvvm/data/respononse/app_exception.dart';
import 'package:project_mvvm/data/respononse/networks/BaseAPiServices.dart';

class Netwokapiservices extends BaseApiServices {
  @override
  Future getGetApiResponse(String url) async {
    dynamic responseJson;
    try {
      final response =
          await http.get(Uri.parse(url)).timeout(Duration(seconds: 10));
      responseJson = returnResponse(response);
    } on SocketException {
      throw FetchDataException("No internet exception");
    }
    return responseJson;
  }

  @override
  Future getPostAPiRespone(String Url, dynamic data) async {
    dynamic responseJson;
    try {
      var headers = {
        'x-api-key': 'reqres-free-v1',
        'Content-Type': 'application/x-www-form-urlencoded',
      };

      Response response =
          await post(Uri.parse(Url), body: data, headers: headers)
              .timeout(Duration(seconds: 10));
      responseJson = returnResponse(response);
      if (responseJson['token'] != null) {
        print("Token:${responseJson['token']}");
      }
      return responseJson;
    } on SocketException {
      throw FetchDataException("no internet communication");
    }
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 401:
        throw BadRequestException(response.body);
      case 402:
        throw UnauthorizedException(response.body);

      default:
        throw Exception("Error Accured while communicating with server" +
            'with status Code' +
            response.statusCode.toString());
    }
  }
}
