import 'package:project_mvvm/data/respononse/networks/BaseAPiServices.dart';
import 'package:project_mvvm/data/respononse/networks/netwokApiServices.dart';
import 'package:project_mvvm/model/movies_model.dart';

import 'package:project_mvvm/res/app_url.dart';

class HomeRepository {
  BaseApiServices _apiServices = Netwokapiservices();
  Future<MovieListModel> fetchMoviesList() async {
    try {
      dynamic response =
          await _apiServices.getGetApiResponse(AppUrl.moviesListEndPoint);
      return response = MovieListModel.fromJson(response);
    } catch (e) {
      throw e;
    }
  }
}
