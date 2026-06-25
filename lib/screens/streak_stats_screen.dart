import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../theme.dart';
import '../widgets/glass_card.dart';
import '../models/reminder.dart';
import '../models/completion_log.dart';
import '../services/database_service.dart';

class StreakStatsScreen extends StatefulWidget {
  const StreakStatsScreen({super.key});

  @override
  State<StreakStatsScreen> createState() => _StreakStatsScreenState();
}

class _StreakStatsScreenState extends State<StreakStatsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: _buildAppBar(),
      body: ValueListenableBuilder<Box<CompletionLog>>(
        valueListenable: DatabaseService.logsBox.listenable(),
        builder: (context, logsBox, _) {
          return ValueListenableBuilder<Box<Reminder>>(
            valueListenable: DatabaseService.remindersBox.listenable(),
            builder: (context, remBox, _) {
              final logs = logsBox.values.toList();
              final reminders = remBox.values.toList();
              
              // Calculate streaks and heatmap
              final heatmap = _calculateHeatmap(logs);
              final streakData = _calculateStreaks(reminders, logs);
              final milestones = _calculateMilestones(streakData);
              
              int currentMaxStreak = 0;
              for (var s in streakData) {
                if (s['streak'] as int > currentMaxStreak) {
                  currentMaxStreak = s['streak'] as int;
                }
              }
              String focusStatus = currentMaxStreak > 7 ? 'Excellent' : (currentMaxStreak > 3 ? 'Good' : 'Building');
              String focusSubtitle = currentMaxStreak > 7 ? 'You are maintaining a strong rhythm.' : 'Keep going to build your rhythm.';

              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildCurrentFocus(focusStatus, focusSubtitle),
                    const SizedBox(height: 32),
                    _buildActivityHeatmap(heatmap),
                    const SizedBox(height: 32),
                    _buildActiveStreaks(streakData),
                    const SizedBox(height: 32),
                    _buildMilestones(milestones),
                    const SizedBox(height: 48),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.surface.withOpacity(0.8),
      elevation: 0,
      flexibleSpace: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(color: Colors.transparent),
        ),
      ),
      leading: IconButton(
        icon: Icon(Icons.menu, color: Theme.of(context).colorScheme.primary),
        onPressed: () {},
      ),
      title: Text(
        'Pulse',
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
          letterSpacing: -1,
        ),
      ),
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: CircleAvatar(
            radius: 16,
            backgroundColor: Theme.of(context).colorScheme.outlineVariant,
            child: Icon(Icons.person, size: 20, color: Theme.of(context).colorScheme.primary),
          ),
        )
      ],
    );
  }

  Widget _buildCurrentFocus(String status, String subtitle) {
    return Column(
      children: [
        Text(
          'CURRENT FOCUS',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          status,
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildActivityHeatmap(List<double> heatmap) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Activity Heatmap',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: [
                Icon(Icons.circle, color: Theme.of(context).colorScheme.secondary, size: 8),
                const SizedBox(width: 4),
                Text(
                  heatmap.where((v) => v > 0).length.toString(), // active days
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            )
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Last 30 days',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        GlassCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: ['M', 'T', 'W', 'T', 'F', 'S', 'S'].map((day) {
                  return Text(
                    day,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 8),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: 28,
                itemBuilder: (context, index) {
                  double intensity = heatmap.length > index ? heatmap[index] : 0.0;
                  return Container(
                    decoration: BoxDecoration(
                      color: intensity > 0
                          ? Theme.of(context).colorScheme.secondary.withOpacity(intensity)
                          : Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActiveStreaks(List<Map<String, dynamic>> streakData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Active Streaks',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        if (streakData.isEmpty)
          Text('No active streaks.', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant))
        else
          ...streakData.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildStreakItem(
                  title: s['title'] as String,
                  subtitle: s['subtitle'] as String,
                  streak: s['streak'] as int,
                  isActive: s['isActive'] as bool,
                ),
              )),
      ],
    );
  }

  Widget _buildStreakItem({required String title, required String subtitle, required int streak, required bool isActive}) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isActive ? Colors.white.withOpacity(0.1) : Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isActive ? Icons.wb_sunny_outlined : Icons.wb_sunny_outlined,
                  color: isActive ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outline,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: isActive ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outline,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                streak.toString(),
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: isActive && streak > 0 ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.outline,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'DAYS',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: isActive && streak > 0 ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.outline,
                  fontSize: 8,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMilestones(List<bool> milestones) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Milestones',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        GlassCard(
          padding: const EdgeInsets.all(24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMilestoneBadge('7-Day\nStreak', Icons.military_tech, isEarned: milestones[0]),
              _buildMilestoneBadge('30-Day\nStreak', Icons.shield, isEarned: milestones[1]),
              _buildMilestoneBadge('100 Days', Icons.diamond, isEarned: milestones[2]),
              _buildMilestoneBadge('Master', Icons.workspace_premium, isEarned: milestones[3]),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMilestoneBadge(String label, IconData icon, {required bool isEarned}) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isEarned ? Theme.of(context).colorScheme.secondary.withOpacity(0.15) : Colors.white.withOpacity(0.05),
            border: Border.all(
              color: isEarned ? Theme.of(context).colorScheme.secondary.withOpacity(0.5) : Colors.white.withOpacity(0.1),
              width: 2,
            ),
          ),
          child: Icon(
            icon,
            color: isEarned ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.outline,
            size: 28,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: isEarned ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outline,
            height: 1.2,
          ),
        ),
      ],
    );
  }

  // --- Helper Methods ---

  List<double> _calculateHeatmap(List<CompletionLog> logs) {
    // Return a 28-item list of intensities [0.0 - 1.0] for the last 28 days
    List<double> heatmap = List.filled(28, 0.0);
    final now = DateTime.now();
    for (var log in logs) {
      if (log.isCompleted) {
        final diff = now.difference(log.timestamp).inDays;
        if (diff >= 0 && diff < 28) {
          int index = 27 - diff;
          heatmap[index] = (heatmap[index] + 0.3).clamp(0.0, 1.0);
        }
      }
    }
    return heatmap;
  }

  List<Map<String, dynamic>> _calculateStreaks(List<Reminder> reminders, List<CompletionLog> logs) {
    List<Map<String, dynamic>> result = [];
    final now = DateTime.now();
    
    for (var r in reminders) {
      final rLogs = logs.where((l) => l.reminderId == r.id && l.isCompleted).toList()
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
      
      int streak = 0;
      if (rLogs.isNotEmpty) {
        // Very basic consecutive day count starting from most recent
        streak = 1;
        DateTime lastDate = rLogs.first.timestamp;
        for (int i = 1; i < rLogs.length; i++) {
          final diff = lastDate.difference(rLogs[i].timestamp).inDays;
          if (diff == 1) {
            streak++;
            lastDate = rLogs[i].timestamp;
          } else if (diff > 1) {
            break;
          }
        }
        // If last completion was more than 1 day ago, streak is broken
        if (now.difference(rLogs.first.timestamp).inDays > 1) {
          streak = 0;
        }
      }

      result.add({
        'title': r.title,
        'subtitle': '${r.repeatType} at ${(r.hour == 0 ? 12 : r.hour).toString().padLeft(2, '0')}:${r.minute.toString().padLeft(2, '0')} ${r.isAm ? 'AM' : 'PM'}',
        'streak': streak,
        'isActive': r.isActive,
      });
    }
    return result;
  }

  List<bool> _calculateMilestones(List<Map<String, dynamic>> streakData) {
    int maxStreak = 0;
    for (var s in streakData) {
      if (s['streak'] as int > maxStreak) {
        maxStreak = s['streak'] as int;
      }
    }
    return [
      maxStreak >= 7,
      maxStreak >= 30,
      maxStreak >= 100,
      maxStreak >= 365 // Master
    ];
  }
}
