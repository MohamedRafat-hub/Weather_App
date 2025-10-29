class WeatherModel {
  String cityName;
  DateTime dateTime;
  String image;
  double currentTemp;
  double maxTemp;
  double minTemp;
  String weatherState;

  WeatherModel(
      {required this.cityName,
      required this.dateTime,
      required this.image,
      required this.currentTemp,
      required this.maxTemp,
      required this.minTemp,
      required this.weatherState});

  factory WeatherModel.fromJson(json) {
    return WeatherModel(
        cityName: json['location']['name'],
        dateTime:DateTime.parse( json['current']['last_updated']),
        image: json['current']['condition']['icon'],
        currentTemp: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
        maxTemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
        minTemp: json['forecast']['forecastday'][0]['day']['mintemp_c'],
        weatherState: json['current']['condition']['text']);
  }
}