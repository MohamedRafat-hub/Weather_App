import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  Future<WeatherModel> getWeather({required String cityName}) async {
    try {
      Dio dio = Dio();
      Response response = await dio.get(
          'https://api.weatherapi.com/v1/forecast.json?key=26c4117ea35e462393f115242250807&q=$cityName&days=1&aqi=no&alerts=no');
      Map<String , dynamic>json = response.data;
      WeatherModel weatherModel = WeatherModel.fromJson(json);
      return weatherModel;
    }catch (e) {
      throw Exception('There was an Error please try again');
    }
  }
}
