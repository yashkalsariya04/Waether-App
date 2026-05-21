import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/forecast.dart';

class ForecastCard extends StatelessWidget {
  const ForecastCard({
    super.key,
    required this.forecast,
    this.compact = false,
  });

  final Forecast forecast;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onPrimary;

    return Container(
      width: compact ? double.infinity : 142,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: compact ? _wideContent(context, color) : _compactContent(context, color),
    );
  }

  Widget _compactContent(BuildContext context, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          DateFormat('EEE').format(forecast.dateTime),
          style: TextStyle(color: color.withValues(alpha: 0.78)),
        ),
        const Spacer(),
        Center(
          child: Image.network(
            forecast.iconUrl,
            width: 56,
            height: 56,
            errorBuilder: (_, _, _) =>
                Icon(Icons.cloud_rounded, color: color, size: 42),
          ),
        ),
        const Spacer(),
        Text(
          '${forecast.temperature.round()}°',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w800,
              ),
        ),
        Text(
          forecast.condition,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: color.withValues(alpha: 0.76)),
        ),
      ],
    );
  }

  Widget _wideContent(BuildContext context, Color color) {
    return Row(
      children: [
        SizedBox(
          width: 64,
          child: Text(
            DateFormat('EEE, MMM d').format(forecast.dateTime),
            style: TextStyle(color: color.withValues(alpha: 0.82)),
          ),
        ),
        Image.network(
          forecast.iconUrl,
          width: 54,
          height: 54,
          errorBuilder: (_, _, _) =>
              Icon(Icons.cloud_rounded, color: color, size: 38),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            forecast.description,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: color, fontWeight: FontWeight.w700),
          ),
        ),
        Text(
          '${forecast.maxTemperature.round()}°/${forecast.minTemperature.round()}°',
          style: TextStyle(color: color, fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}
