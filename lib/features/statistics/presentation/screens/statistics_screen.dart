import 'package:flutter/material.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'This week',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _DayBarPlaceholder(day: 'Mo', count: '1', percent: 0.5),
                        _DayBarPlaceholder(day: 'Tu', count: '2', percent: 1.0),
                        _DayBarPlaceholder(day: 'We', count: '1', percent: 0.5),
                        _DayBarPlaceholder(day: 'Th', count: '0', percent: 0.0),
                        _DayBarPlaceholder(day: 'Fr', count: '0', percent: 0.0),
                        _DayBarPlaceholder(day: 'Sa', count: '0', percent: 0.0),
                        _DayBarPlaceholder(day: 'Su', count: '0', percent: 0.0),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Completed habits by day. Bars show the share of scheduled habits you finished.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DayBarPlaceholder extends StatelessWidget {
  final String day;
  final String count;
  final double percent;

  const _DayBarPlaceholder({
    required this.day,
    required this.count,
    required this.percent,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Container(
          height: 100,
          width: 24,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              heightFactor: percent == 0 ? 0.05 : percent,
              child: Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          count,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        ),
        Text(
          day,
          style: const TextStyle(color: Colors.grey, fontSize: 11),
        ),
      ],
    );
  }
}
