import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/weather_provider.dart';
import '../utils/weather_gradient.dart';
import '../widgets/city_search_bar.dart';
import '../widgets/custom_loading_widget.dart';
import '../widgets/weather_card.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  static const routeName = '/search';

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(
      builder: (context, provider, _) {
        final weather = provider.currentWeather;

        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(title: const Text('Search')),
          body: Container(
            decoration: BoxDecoration(
              gradient: WeatherGradient.fromCondition(
                weather?.condition,
                Theme.of(context).brightness,
              ),
            ),
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  CitySearchBar(
                    onSubmitted: (city) async {
                      await provider.searchCity(city);
                      if (context.mounted && provider.errorMessage == null) {
                        Navigator.of(context).pop();
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                  if (provider.isLoading)
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.5,
                      child: const CustomLoadingWidget(message: 'Searching...'),
                    )
                  else if (provider.errorMessage != null)
                    _SearchError(message: provider.errorMessage!)
                  else if (weather != null)
                    WeatherCard(weather: weather),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SearchError extends StatelessWidget {
  const _SearchError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline_rounded, color: Colors.white),
          const SizedBox(width: 12),
          Expanded(
            child: Text(message, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
