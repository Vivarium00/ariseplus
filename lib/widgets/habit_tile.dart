import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../theme/app_theme.dart';

class HabitTile extends StatelessWidget {
  final Habit habit;
  final VoidCallback onToggle;
  final bool showStreak;
  final VoidCallback? onDelete;

  const HabitTile({
    super.key,
    required this.habit,
    required this.onToggle,
    this.showStreak = false,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final done  = habit.isCompletedToday();
    final color = _hexColor(habit.colorHex);

    return GestureDetector(
      onTap: onToggle,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: done ? color.withValues(alpha: 0.12) : AppTheme.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: done ? color.withValues(alpha: 0.4) : const Color(0xFF2D2D4E),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: color.withValues(alpha: done ? 0.25 : 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(_iconData(habit.icon), color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    habit.name,
                    style: TextStyle(
                      color: done
                          ? Colors.white.withValues(alpha: 0.6)
                          : Colors.white,
                      fontSize: 15,
                      decoration: done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  if (showStreak && habit.currentStreak > 0)
                    Row(
                      children: [
                        const Icon(Icons.local_fire_department,
                            color: Colors.orange, size: 13),
                        const SizedBox(width: 2),
                        Text(
                          '${habit.currentStreak} dias de racha',
                          style: TextStyle(color: color, fontSize: 11),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            if (onDelete != null)
              IconButton(
                icon: const Icon(Icons.delete_outline,
                    size: 18, color: AppTheme.textMuted),
                onPressed: onDelete,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            const SizedBox(width: 8),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: done ? color : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: done ? color : const Color(0xFF444460),
                  width: 2,
                ),
              ),
              child: done
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconData(String icon) {
    switch (icon) {
      case 'meditar':   return Icons.self_improvement;
      case 'leer':      return Icons.menu_book;
      case 'ejercicio': return Icons.directions_run;
      case 'agua':      return Icons.water_drop;
      case 'diario':    return Icons.edit_note;
      case 'comida':    return Icons.restaurant;
      case 'dormir':    return Icons.bedtime;
      case 'caminar':   return Icons.directions_walk;
      default:          return Icons.check_circle_outline;
    }
  }

  Color _hexColor(String hex) {
    try {
      return Color(int.parse('FF${hex.replaceAll('#', '')}', radix: 16));
    } catch (_) {
      return AppTheme.primary;
    }
  }
}
