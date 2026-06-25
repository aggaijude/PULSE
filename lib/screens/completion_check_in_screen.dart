import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/pulse_background.dart';
import '../services/database_service.dart';


class CompletionCheckInScreen extends StatelessWidget {
  final String reminderId;
  const CompletionCheckInScreen({super.key, required this.reminderId});

  @override
  Widget build(BuildContext context) {
    final reminder = DatabaseService.remindersBox.get(reminderId);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Stack(
        children: [
          PulseBackground(
            ambient: true,
            pulseColor: Theme.of(context).colorScheme.primary,
            child: const SizedBox.expand(),
          ),
          Positioned(
            top: 40,
            right: 16,
            child: IconButton(
              icon: Icon(Icons.close, color: Theme.of(context).colorScheme.onSurfaceVariant),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GlassCard(
                    width: 64,
                    height: 64,
                    level2: true,
                    borderRadius: BorderRadius.circular(16),
                    child: Icon(Icons.person,
                        size: 32, color: Theme.of(context).colorScheme.primary),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'CONSISTENCY IS THE KEY TO MASTERY.',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontStyle: FontStyle.italic,
                      letterSpacing: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Did you complete\n${reminder?.title ?? 'this task'}?',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  Column(
                    children: [
                      GlassCard(
                        interactive: true,
                        level2: false,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        onTap: () async {
                          if (reminder != null) {
                            await DatabaseService.logCompletion(reminder.id, false);
                            if (reminder.repeatType != 'Daily') {
                              await DatabaseService.toggleReminderActive(reminder.id, false);
                            }
                          }
                          if (context.mounted) Navigator.of(context).pop(false);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.close,
                                size: 20, color: Theme.of(context).colorScheme.onSurfaceVariant),
                            const SizedBox(width: 8),
                            Text(
                              'No',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: () async {
                          if (reminder != null) {
                            await DatabaseService.logCompletion(reminder.id, true);
                            if (reminder.repeatType != 'Daily') {
                              await DatabaseService.toggleReminderActive(reminder.id, false);
                            }
                          }
                          if (context.mounted) Navigator.of(context).pop(true);
                        },
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.secondary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Theme.of(context).colorScheme.secondary.withOpacity(0.3),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(context).colorScheme.secondary.withOpacity(0.2),
                                blurRadius: 20,
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.check,
                                  size: 20, color: Theme.of(context).colorScheme.secondary),
                              const SizedBox(width: 8),
                              Text(
                                'Yes',
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(color: Theme.of(context).colorScheme.secondary, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
