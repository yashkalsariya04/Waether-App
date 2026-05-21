import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/weather_provider.dart';
import '../widgets/custom_loading_widget.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const routeName = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startApp());
  }

  Future<void> _startApp() async {
    await context.read<WeatherProvider>().loadDefaultWeather();
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF38BDF8), Color(0xFF2563EB), Color(0xFF14B8A6)],
          ),
        ),
        child: CustomLoadingWidget(message: 'Premium Weather'),
      ),
    );
  }
}
