import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

import 'model/weather.dart';
import 'weather_city_name.dart';
import 'weather_view_model.dart';
import '../../ui/async_value_view.dart';

class WeatherScreen extends ConsumerStatefulWidget {
  const WeatherScreen({super.key});

  @override
  ConsumerState<WeatherScreen> createState() =>
      _WeatherScreenState();
}

class _WeatherScreenState extends ConsumerState<WeatherScreen> {

  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(weatherViewModelProvider);

    ref.listen(weatherViewModelProvider, (previous, next) {
      if (previous?.isLoading == next.isLoading) {
        return;
      }

      if (next.isLoading) {
        SmartDialog.showLoading(msg: '検索中...');
      } else {
        SmartDialog.dismiss(status: SmartStatus.loading);
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather Search"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body:
      Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          alignment: Alignment.center,
          child:AsyncValueView(
            value: state,
            onRetry: _searchWeather,
            builder: (weather) {
              if (weather == null) {
                return _cityInputField();
              }
              return _buildColumnWithData(weather);
            },
          ),
      ),
    );
  }

  @override
  void dispose() {
    _focusNode.dispose();
    SmartDialog.dismiss(status: SmartStatus.loading);
    super.dispose();
  }

  Column _buildColumnWithData(Weather weather) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: <Widget>[
        Text(
          weather.cityName,
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          // Display the temperature with 1 decimal place
          "${weather.temperatureCelsius.toStringAsFixed(1)} °C",
          style: const TextStyle(fontSize: 80),
        ),
        _cityInputField()
      ],
    );
  }

  // 入力欄
  Widget _cityInputField() {
    final searchWord = ref.watch(weatherCityNameProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 50),
      child: TextField(
        focusNode: _focusNode,
        onChanged: (value) {
          ref.read(weatherCityNameProvider.notifier)
              .update(value);
        },
        onSubmitted: (value) {
          _searchWeather();
        },
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: "Enter a city",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          suffixIcon: const Icon(Icons.search),
        ),
      ),
    );
  }

  void _searchWeather() {
    final searchWord = ref.read(weatherCityNameProvider).trim();

    if (searchWord.isEmpty) return;

    _focusNode.unfocus();

    ref.read(weatherViewModelProvider.notifier)
        .fetchWeather(searchWord);
  }
}


