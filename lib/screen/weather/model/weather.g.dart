// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Weather _$WeatherFromJson(Map<String, dynamic> json) => _Weather(
  cityName: json['cityName'] as String,
  temperatureCelsius: (json['temperatureCelsius'] as num).toDouble(),
);

Map<String, dynamic> _$WeatherToJson(_Weather instance) => <String, dynamic>{
  'cityName': instance.cityName,
  'temperatureCelsius': instance.temperatureCelsius,
};
