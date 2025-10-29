import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/weather_cubit/get_weather_state.dart';
import 'package:weather_app/views/search_view.dart';
import 'package:weather_app/widgets/no_weather_body.dart';
import 'package:weather_app/widgets/weather_info_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context){
              return SearchView();
            }));
          }, icon: Icon(Icons.search ,color: Colors.white, size: 30,)),
        ],
        title: const Text('Weather App' , style: TextStyle(color: Colors.white , fontSize: 24),),
      ),
      body: BlocBuilder<GetWeatherCubit, WeatherState>(
        builder: (context, state) {
          if (state is GetWeatherLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is GetWeatherSuccess) {
            return WeatherInfoBody();
          } else if (state is GetWeatherFailure) {
            return Center(
              child: Text(
                'There was an Error. Please try again',
                style: TextStyle(fontSize: 20, color: Colors.red),
              ),
            );
          }
          else
            {
              return NoWeatherBody();
            }
        },
      ),
    );
  }
}
