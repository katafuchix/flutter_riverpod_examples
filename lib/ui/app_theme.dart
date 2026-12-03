import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';

final appTheme = ThemeData(
  colorScheme: const ColorScheme.light(
    primary: Color.fromRGBO(255, 26, 0, 1),
    secondary: Colors.amber,
    surface: Colors.white,
  ),
  scaffoldBackgroundColor: Colors.white,
  useMaterial3: false,
  // Android標準の遷移はフェード中に背景の白が透けて、
  // ヘッダがちらつくので、不透明のまま横にスライドする遷移にする
  pageTransitionsTheme: const PageTransitionsTheme(
    builders: {TargetPlatform.android: CupertinoPageTransitionsBuilder()},
  ),
);
