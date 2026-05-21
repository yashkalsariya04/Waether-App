import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/forecast_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/splash_screen.dart';
import 'services/weather_provider.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(const PremiumWeatherApp());
}

class PremiumWeatherApp extends StatelessWidget {
  const PremiumWeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherProvider(),
      child: MaterialApp(
        title: 'Premium Weather',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        initialRoute: SplashScreen.routeName,
        routes: {
          SplashScreen.routeName: (_) => const SplashScreen(),
          HomeScreen.routeName: (_) => const HomeScreen(),
          SearchScreen.routeName: (_) => const SearchScreen(),
          ForecastScreen.routeName: (_) => const ForecastScreen(),
        },
      ),
    );
  }
}
