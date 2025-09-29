import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fridge_chef/core/services/timer_service.dart';

class CookingScreen extends StatelessWidget {
  const CookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TimerService>(
      create: (_) => TimerService(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Cooking')),
        body: Center(
          child: Consumer<TimerService>(
            builder: (context, timer, _) {
              final minutes = (timer.secondsRemaining ~/ 60).toString().padLeft(2, '0');
              final seconds = (timer.secondsRemaining % 60).toString().padLeft(2, '0');
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('$minutes:$seconds', style: Theme.of(context).textTheme.displayMedium),
                  const SizedBox(height: 16),
                  Wrap(spacing: 8, children: [
                    FilledButton(onPressed: () => timer.startTimer(1), child: const Text('Старт 1 мин')),
                    FilledButton(onPressed: () => timer.addTime(1), child: const Text('+1 мин')),
                    OutlinedButton(onPressed: timer.isActive ? timer.pauseTimer : null, child: const Text('Пауза')),
                    TextButton(onPressed: timer.stopTimer, child: const Text('Стоп')),
                  ]),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}


