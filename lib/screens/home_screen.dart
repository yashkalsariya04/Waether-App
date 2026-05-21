import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../services/weather_provider.dart';
import '../utils/weather_gradient.dart';
import '../widgets/custom_loading_widget.dart';
import '../widgets/forecast_card.dart';
import '../widgets/weather_card.dart';
import 'forecast_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const routeName = '/home';

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(
      builder: (context, provider, _) {
        final weather = provider.currentWeather;
        final gradient = WeatherGradient.fromCondition(
          weather?.condition,
          Theme.of(context).brightness,
        );

        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            title: const Text('Weather'),
            actions: [
              IconButton(
                tooltip: 'Use current location',
                onPressed: provider.loadCurrentLocationWeather,
                icon: const Icon(Icons.my_location_rounded),
              ),
              IconButton(
                tooltip: 'Search city',
                onPressed: () => Navigator.of(context).pushNamed(SearchScreen.routeName),
                icon: const Icon(Icons.search_rounded),
              ),
            ],
          ),
          body: Container(
            decoration: BoxDecoration(gradient: gradient),
            child: SafeArea(
              child: RefreshIndicator(
                onRefresh: provider.refresh,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                  children: [
                    if (provider.isLoading && weather == null)
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.68,
                        child: const CustomLoadingWidget(),
                      )
                    else if (weather != null) ...[
                      Text(
                        DateFormat('EEEE, MMMM d').format(weather.dateTime),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimary
                                  .withValues(alpha: 0.82),
                            ),
                      ),
                      const SizedBox(height: 16),
                      WeatherCard(weather: weather),
                      const SizedBox(height: 18),
                      _ErrorBanner(message: provider.errorMessage),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Text(
                            '5-day forecast',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: Theme.of(context).colorScheme.onPrimary,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () => Navigator.of(context)
                                .pushNamed(ForecastScreen.routeName),
                            child: const Text('View all'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 176,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: provider.forecast.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            return ForecastCard(forecast: provider.forecast[index]);
                          },
                        ),
                      ),
                    ] else
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.68,
                        child: _EmptyState(message: provider.errorMessage),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    if (message == null) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.redAccent.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline_rounded, color: Colors.white),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message!,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onPrimary;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_rounded, color: color, size: 64),
            const SizedBox(height: 16),
            Text(
              message ?? 'Weather data is unavailable.',
              textAlign: TextAlign.center,
              style: TextStyle(color: color, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
