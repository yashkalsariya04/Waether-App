import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/weather_provider.dart';
import '../utils/weather_gradient.dart';
import '../widgets/forecast_card.dart';

class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  static const routeName = '/forecast';

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(title: Text('${provider.activeCity} Forecast')),
          body: Container(
            decoration: BoxDecoration(
              gradient: WeatherGradient.fromCondition(
                provider.currentWeather?.condition,
                Theme.of(context).brightness,
              ),
            ),
            child: SafeArea(
              child: RefreshIndicator(
                onRefresh: provider.refresh,
                child: ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: provider.forecast.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return ForecastCard(
                      forecast: provider.forecast[index],
                      compact: true,
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
