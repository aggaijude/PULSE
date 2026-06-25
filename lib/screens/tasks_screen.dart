import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:hive_flutter/hive_flutter.dart';
import '../theme.dart';
import '../widgets/glass_card.dart';
import '../models/reminder.dart';
import '../services/database_service.dart';
import '../services/notification_service.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Student', 'Office', 'Health', 'Personal'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildFilterRow(),
          Expanded(
            child: ValueListenableBuilder<Box<Reminder>>(
              valueListenable: DatabaseService.remindersBox.listenable(),
              builder: (context, box, _) {
                final allTasks = box.values.toList();
                
                final filteredTasks = _selectedFilter == 'All'
                    ? allTasks
                    : allTasks.where((t) => t.category == _selectedFilter).toList();

                if (filteredTasks.isEmpty) {
                  return Center(
                    child: Text(
                      'No tasks found.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  itemCount: filteredTasks.length,
                  itemBuilder: (context, index) {
                    final task = filteredTasks[index];
                    
                    final timeString = '${(task.hour == 0 ? 12 : task.hour).toString().padLeft(2, '0')}:${task.minute.toString().padLeft(2, '0')} ${task.isAm ? 'AM' : 'PM'}';
                    IconData icon;
                    switch (task.category) {
                      case 'Student':
                        icon = Icons.science_outlined;
                        break;
                      case 'Office':
                        icon = Icons.computer_outlined;
                        break;
                      case 'Health':
                        icon = Icons.fitness_center_outlined;
                        break;
                      default:
                        icon = Icons.person_outline;
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Dismissible(
                          key: Key(task.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.errorContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 24),
                            child: Icon(Icons.delete_outline, color: PulseTheme.onErrorContainer),
                          ),
                          onDismissed: (direction) async {
                            await DatabaseService.deleteReminder(task.id);
                            await NotificationService.cancelAlarm(task.id);
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _buildTaskCard(
                              title: task.title,
                              subtitle: '${task.category} • ${task.repeatType}',
                              time: timeString,
                              icon: icon,
                              isActive: task.isActive,
                              onToggle: (val) async {
                                await DatabaseService.toggleReminderActive(task.id, val);
                                if (val) {
                                  await NotificationService.scheduleAlarm(task);
                                } else {
                                  await NotificationService.cancelAlarm(task.id);
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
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
      title: Text(
        'Tasks',
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildFilterRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: _filters.map((filter) {
          final isSelected = _selectedFilter == filter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedFilter = filter;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white.withOpacity(0.1) : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? Colors.white.withOpacity(0.2) : Colors.white.withOpacity(0.05),
                  ),
                ),
                child: Text(
                  filter,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outline,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTaskCard({required String title, required String subtitle, required String time, required IconData icon, required bool isActive, required ValueChanged<bool> onToggle}) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      interactive: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: Theme.of(context).colorScheme.outline, size: 20),
              Row(
                children: [
                  Text(
                    time,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: isActive ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outline,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Switch(
                    value: isActive,
                    onChanged: onToggle,
                    activeColor: Theme.of(context).colorScheme.surface,
                    activeTrackColor: Theme.of(context).colorScheme.secondary,
                    inactiveTrackColor: Colors.white.withOpacity(0.1),
                    inactiveThumbColor: Theme.of(context).colorScheme.outline,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: isActive ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outline,
              fontWeight: FontWeight.bold,
              decoration: isActive ? null : TextDecoration.lineThrough,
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
      ),
    );
  }
}
