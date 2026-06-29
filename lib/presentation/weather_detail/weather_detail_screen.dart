import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../../core/constants/app_strings.dart';
import '../../core/di/injection_container.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/weather_utils.dart';
import '../widgets/animated_temperature.dart';
import '../widgets/weather_info_tile.dart';
import 'cubit/weather_detail_cubit.dart';

class WeatherDetailScreen extends StatelessWidget {
  final String cityName;

  const WeatherDetailScreen({super.key, required this.cityName});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<WeatherDetailCubit>()..loadWeather(cityName),
      child: const _WeatherDetailView(),
    );
  }
}

class _WeatherDetailView extends StatelessWidget {
  const _WeatherDetailView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<WeatherDetailCubit, WeatherDetailState>(
        builder: (context, state) {
          if (state is WeatherDetailLoading || state is WeatherDetailInitial) {
            return Container(
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
              ),
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppColors.accentBlue,
                ),
              ),
            );
          }

          if (state is WeatherDetailError) {
            return Container(
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: AppColors.error,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      state.message,
                      style: const TextStyle(color: Colors.white),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Go Back'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state is WeatherDetailLoaded) {
            final weather = state.weather;
            final forecast = state.forecast;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 800),
              decoration: BoxDecoration(
                gradient: WeatherUtils.getWeatherGradient(weather.weatherMain),
              ),
              child: RefreshIndicator(
                onRefresh: () async {
                  await context
                      .read<WeatherDetailCubit>()
                      .refresh(weather.cityName);
                },
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    SliverAppBar(
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      pinned: true,
                      leading: IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      title: Text(
                        weather.cityName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      centerTitle: true,
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          children: [
                            Lottie.asset(
                              WeatherUtils.getLottieAsset(weather.weatherMain),
                              height: 180,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(height: 16),
                            AnimatedTemperature(
                              temperature: weather.temperature,
                            ),
                            Text(
                              weather.weatherDescription.toUpperCase(),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    letterSpacing: 2,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                            ),
                            const SizedBox(height: 40),

                            // Current weather details
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: AppColors.glassMorphism,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: AppColors.glassBorder,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      WeatherInfoTile(
                                        icon: Icons.thermostat,
                                        label: AppStrings.feelsLike,
                                        value: WeatherUtils.formatTemperature(
                                          weather.feelsLike,
                                        ),
                                      ),
                                      WeatherInfoTile(
                                        icon: Icons.water_drop_outlined,
                                        label: AppStrings.humidity,
                                        value: WeatherUtils.formatHumidity(
                                          weather.humidity,
                                        ),
                                      ),
                                      WeatherInfoTile(
                                        icon: Icons.air,
                                        label: AppStrings.windSpeed,
                                        value: WeatherUtils.formatWindSpeed(
                                          weather.windSpeed,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 16),
                                    child: Divider(
                                      color: AppColors.glassBorder,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      WeatherInfoTile(
                                        icon: Icons.visibility_outlined,
                                        label: AppStrings.visibility,
                                        value: WeatherUtils.formatVisibility(
                                          weather.visibility,
                                        ),
                                      ),
                                      WeatherInfoTile(
                                        icon: Icons.speed,
                                        label: AppStrings.pressure,
                                        value: WeatherUtils.formatPressure(
                                          weather.pressure,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 40),

                            // 5-Day Forecast title
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                AppStrings.fiveDayForecast,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                              ),
                            ),

                            const SizedBox(height: 16),

                            // 5-Day Forecast improved visualization
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.glassMorphism,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                  color: AppColors.glassBorder,
                                ),
                              ),
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  final dailyItems = forecast.dailyItems;

                                  if (dailyItems.isEmpty) {
                                    return const Padding(
                                      padding: EdgeInsets.all(16),
                                      child: Text(
                                        'No forecast data available',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    );
                                  }

                                  final lowestTemp = dailyItems
                                      .map((e) => e.tempMin)
                                      .reduce((a, b) => a < b ? a : b);

                                  final highestTemp = dailyItems
                                      .map((e) => e.tempMax)
                                      .reduce((a, b) => a > b ? a : b);

                                  final tempRange =
                                      (highestTemp - lowestTemp).abs() < 1
                                          ? 1.0
                                          : highestTemp - lowestTemp;

                                  return Column(
                                    children: dailyItems.map((item) {
                                      final startFraction =
                                          ((item.tempMin - lowestTemp) /
                                                  tempRange)
                                              .clamp(0.0, 1.0)
                                              .toDouble();

                                      final widthFraction =
                                          ((item.tempMax - item.tempMin).abs() /
                                                  tempRange)
                                              .clamp(0.12, 1.0)
                                              .toDouble();

                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 14,
                                        ),
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              width: 55,
                                              child: Text(
                                                WeatherUtils.getDayName(
                                                  item.dateTime,
                                                ),
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 55,
                                              child: Row(
                                                children: [
                                                  Text(
                                                    WeatherUtils
                                                        .getWeatherEmoji(
                                                      item.weatherMain,
                                                    ),
                                                    style: const TextStyle(
                                                      fontSize: 22,
                                                    ),
                                                  ),
                                                  if (item.precipitationProbability >
                                                      0) ...[
                                                    const SizedBox(width: 4),
                                                    Text(
                                                      '${(item.precipitationProbability * 100).round()}%',
                                                      style: const TextStyle(
                                                        color: AppColors
                                                            .accentCyan,
                                                        fontSize: 11,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: Column(
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        WeatherUtils
                                                            .formatTemperature(
                                                          item.tempMin,
                                                        ),
                                                        style: TextStyle(
                                                          color: Colors.white
                                                              .withOpacity(
                                                            0.65,
                                                          ),
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                      Text(
                                                        WeatherUtils
                                                            .formatTemperature(
                                                          item.tempMax,
                                                        ),
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 8),
                                                  SizedBox(
                                                    height: 8,
                                                    child: LayoutBuilder(
                                                      builder: (
                                                        context,
                                                        barConstraints,
                                                      ) {
                                                        final trackWidth =
                                                            barConstraints
                                                                .maxWidth;
                                                        final lineWidth =
                                                            widthFraction *
                                                                trackWidth;
                                                        final left =
                                                            startFraction *
                                                                trackWidth;

                                                        final safeWidth =
                                                            lineWidth >
                                                                    trackWidth
                                                                ? trackWidth
                                                                : lineWidth;

                                                        final maxLeft =
                                                            trackWidth -
                                                                safeWidth;
                                                        final safeLeft =
                                                            left > maxLeft
                                                                ? maxLeft
                                                                : left;

                                                        return Stack(
                                                          children: [
                                                            Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Colors
                                                                    .white
                                                                    .withOpacity(
                                                                  0.15,
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                  20,
                                                                ),
                                                              ),
                                                            ),
                                                            Positioned(
                                                              left: safeLeft,
                                                              width: safeWidth,
                                                              top: 0,
                                                              bottom: 0,
                                                              child:
                                                                  AnimatedContainer(
                                                                duration:
                                                                    const Duration(
                                                                  milliseconds:
                                                                      600,
                                                                ),
                                                                curve: Curves
                                                                    .easeOut,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  gradient:
                                                                      const LinearGradient(
                                                                    colors: [
                                                                      AppColors
                                                                          .accentBlue,
                                                                      AppColors
                                                                          .accentCyan,
                                                                    ],
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                    20,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
