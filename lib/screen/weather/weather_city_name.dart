import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'weather_city_name.g.dart';

@riverpod
class WeatherCityName extends _$WeatherCityName {
  @override
  String build() => '';

  void update(String value) {
    state = value;
  }

  void clear() {
    state = '';
  }
}