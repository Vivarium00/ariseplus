import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';
import '../providers/habits_provider.dart';
import '../providers/goals_provider.dart';
import '../providers/food_provider.dart';
import '../providers/meditation_provider.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final habits     = context.watch<HabitsProvider>();
    final goals      = context.watch<GoalsProvider>();
    final food       = context.watch<FoodProvider>();
    final meditation = context.watch<MeditationProvider>();
    final weekly     = habits.getWeeklyData();

    return Scaffold(
      appBar: AppBar(title: const Text('Estadísticas')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                _StatCard(label: 'Hábitos activos', value: '${habits.habits.length}',        color: AppTheme.primary),
                _StatCard(label: 'Racha máxima',    value: '${habits.totalStreak} días',     color: AppTheme.coral),
                _StatCard(label: 'Metas activas',   value: '${goals.activeGoals.length}',    color: AppTheme.accent),
                _StatCard(label: 'Calorías hoy',    value: '${food.todayCalories} kcal',     color: AppTheme.amber),
                _StatCard(label: 'Min. meditados',  value: '${meditation.totalMinutes}',     color: AppTheme.primaryDark),
                _StatCard(label: 'Metas logradas',  value: '${goals.completedGoals.length}', color: const Color(0xFF1D9E75)),
              ],
            ),
            const SizedBox(height: 24),
            Text('Hábitos por día (esta semana)',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 14),
            Container(
              height: 200,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.card,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF2D2D4E)),
              ),
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: (habits.habits.length + 1).toDouble(),
                  barGroups: weekly.entries.toList().asMap().entries.map((e) {
                    return BarChartGroupData(
                      x: e.key,
                      barRods: [
                        BarChartRodData(
                          toY: e.value.value.toDouble(),
                          color: AppTheme.primary,
                          width: 20,
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(4)),
                        ),
                      ],
                    );
                  }).toList(),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (v, _) => Text(
                          weekly.keys.toList()[v.toInt()],
                          style: const TextStyle(
                              color: AppTheme.textMuted, fontSize: 12),
                        ),
                      ),
                    ),
                    leftTitles:  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles:   const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: FlGridData(
                    getDrawingHorizontalLine: (_) =>
                        const FlLine(color: Color(0xFF2D2D4E), strokeWidth: 0.5),
                  ),
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label, value;
  final Color  color;
  const _StatCard({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: color.withValues(alpha: 0.8), fontSize: 12)),
          Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

