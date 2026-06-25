import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/pulse_background.dart';
import '../services/database_service.dart';
import '../services/notification_service.dart';

class ActiveAlarmScreen extends StatefulWidget {
  final String reminderId;
  const ActiveAlarmScreen({super.key, required this.reminderId});

  @override
  State<ActiveAlarmScreen> createState() => _ActiveAlarmScreenState();
}

class _ActiveAlarmScreenState extends State<ActiveAlarmScreen> {
  @override
  Widget build(BuildContext context) {
    final reminder = DatabaseService.remindersBox.get(widget.reminderId);

    if (reminder == null) {
      return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: Center(
          child: Text('Reminder not found.', style: TextStyle(color: Theme.of(context).colorScheme.primary)),
        ),
      );
    }

    final timeString = '${(reminder.hour == 0 ? 12 : reminder.hour).toString().padLeft(2, '0')}:${reminder.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Stack(
        children: [
          PulseBackground(
            ambient: false,
            pulseColor: Theme.of(context).colorScheme.primary,
            child: const SizedBox.expand(),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.notifications_active, color: Theme.of(context).colorScheme.primary),
                      Text(
                        'ALARM ACTIVE',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          letterSpacing: 2.0,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.close, color: Theme.of(context).colorScheme.primary),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          timeString,
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontSize: 72,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          reminder.title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Scheduled for $timeString ${reminder.isAm ? 'AM' : 'PM'}',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48.0),
                  child: Column(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () async {
                          await NotificationService.snoozeAlarm(reminder);
                          if (mounted) Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white.withOpacity(0.1),
                          foregroundColor: Theme.of(context).colorScheme.onSurfaceVariant,
                          elevation: 0,
                          minimumSize: const Size(double.infinity, 64),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: Colors.white.withOpacity(0.05)),
                          ),
                        ),
                        icon: Icon(Icons.snooze, size: 24),
                        label: Text('Snooze 10m', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () async {
                          Navigator.pushReplacementNamed(
                            context,
                            '/completion_check_in',
                            arguments: reminder.id,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          foregroundColor: PulseTheme.surfaceContainerLowest,
                          elevation: 0,
                          minimumSize: const Size(double.infinity, 64),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: Icon(Icons.check_circle_outline, size: 24),
                        label: Text('Dismiss', style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: PulseTheme.surfaceContainerLowest,
                          fontWeight: FontWeight.bold,
                        )),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
