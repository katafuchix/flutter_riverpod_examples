// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_city_name.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WeatherCityName)
final weatherCityNameProvider = WeatherCityNameProvider._();

final class WeatherCityNameProvider
    extends $NotifierProvider<WeatherCityName, String> {
  WeatherCityNameProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weatherCityNameProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weatherCityNameHash();

  @$internal
  @override
  WeatherCityName create() => WeatherCityName();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$weatherCityNameHash() => r'fd89cb4447d310efc9a1c95f106035fbc31d2d27';

abstract class _$WeatherCityName extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
