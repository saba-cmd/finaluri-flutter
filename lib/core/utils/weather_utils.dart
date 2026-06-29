import '../theme/app_theme.dart';
import 'package:flutter/material.dart';

class WeatherUtils {
  static String getLottieAsset(String weatherMain) {
    switch (weatherMain.toLowerCase()) {
      case 'thunderstorm':
        return 'assets/lottie/thunderstorm.json';
      case 'drizzle':
      case 'rain':
        return 'assets/lottie/rainy.json';
      case 'snow':
        return 'assets/lottie/snowy.json';
      case 'clear':
        return 'assets/lottie/sunny.json';
      case 'clouds':
        return 'assets/lottie/cloudy.json';
      default:
        return 'assets/lottie/cloudy.json';
    }
  }

  static LinearGradient getWeatherGradient(String weatherMain) {
    switch (weatherMain.toLowerCase()) {
      case 'clear':
        return AppColors.sunnyGradient;
      case 'rain':
      case 'drizzle':
        return AppColors.rainyGradient;
      case 'thunderstorm':
        return AppColors.stormyGradient;
      default:
        return AppColors.primaryGradient;
    }
  }

  static Color getWeatherColor(String weatherMain) {
    switch (weatherMain.toLowerCase()) {
      case 'clear':
        return AppColors.sunny;
      case 'clouds':
        return AppColors.cloudy;
      case 'rain':
      case 'drizzle':
        return AppColors.rainy;
      case 'snow':
        return AppColors.snowy;
      case 'thunderstorm':
        return AppColors.stormy;
      default:
        return AppColors.foggy;
    }
  }

  static String formatTemperature(double temp) => '${temp.round()}\u00b0';
  static String formatWindSpeed(double speed) => '${speed.toStringAsFixed(1)} m/s';
  static String formatHumidity(int humidity) => '$humidity%';
  static String formatVisibility(int visibility) {
    final km = visibility / 1000;
    return '${km.toStringAsFixed(1)} km';
  }
  static String formatPressure(int pressure) => '$pressure hPa';

  static String getDayName(DateTime date) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[date.weekday - 1];
  }

  static String getWeatherEmoji(String weatherMain) {
    switch (weatherMain.toLowerCase()) {
      case 'clear': return '\u2600\ufe0f';
      case 'clouds': return '\u26c5';
      case 'rain':
      case 'drizzle': return '\ud83c\udf27\ufe0f';
      case 'snow': return '\u2744\ufe0f';
      case 'thunderstorm': return '\u26c8\ufe0f';
      default: return '\ud83c\udf24\ufe0f';
    }
  }
}
