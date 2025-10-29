import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/weather_cubit/get_weather_state.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

class GetWeatherCubit extends Cubit<WeatherState>
{
  GetWeatherCubit() : super(WeatherInitalState());
  late WeatherModel weatherModel;
  void getWeather({required String cityName}) async
  {
    try {
      emit(GetWeatherLoading());
      weatherModel = await WeatherService().getWeather(cityName: cityName);
      emit(GetWeatherSuccess());
    } on Exception catch (e) {
      emit(GetWeatherFailure());
    }
  }
}