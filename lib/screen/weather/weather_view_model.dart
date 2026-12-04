import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'model/weather.dart';
import 'repository/weather_repository_provider.dart';

part 'weather_view_model.g.dart';

@riverpod
class WeatherViewModel extends _$WeatherViewModel {
  @override
  FutureOr<Weather?> build() {
    // 初期状態ではデータを取得しない
    return null;
  }

  Future<void> fetchWeather(String cityName) async {
    if (state.isLoading || cityName.trim().isEmpty) {
      return;
    }

    state = const AsyncLoading();

    state = await AsyncValue.guard(() {
      return ref.read(weatherRepositoryProvider).fetchWeather(cityName);
    });
  }
}