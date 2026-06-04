import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../providers/habits_provider.dart';
import '../providers/goals_provider.dart';
import '../providers/auth_provider.dart';
import '../providers/food_provider.dart';
import '../widgets/habit_tile.dart';
import 'habits_screen.dart';
import 'goals_screen.dart';
import 'journal_screen.dart';
import 'meditation_screen.dart';
import 'food_screen.dart';
import 'stats_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _idx = 0;
  final _screens = const [
    _DashboardTab(),
    HabitsScreen(),
    FoodScreen(),
    JournalScreen(),
    MeditationScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _idx, children: _screens),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFF2D2D4E), width: 0.5)),
        ),
        child: BottomNavigationBar(
          currentIndex: _idx,
          onTap: (i) => setState(() => _idx = i),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined),              activeIcon: Icon(Icons.home),             label: 'Inicio'),
            BottomNavigationBarItem(icon: Icon(Icons.check_circle_outline),       activeIcon: Icon(Icons.check_circle),     label: 'Habitos'),
            BottomNavigationBarItem(icon: Icon(Icons.restaurant_outlined),        activeIcon: Icon(Icons.restaurant),       label: 'Nutricion'),
            BottomNavigationBarItem(icon: Icon(Icons.book_outlined),              activeIcon: Icon(Icons.book),             label: 'Diario'),
            BottomNavigationBarItem(icon: Icon(Icons.self_improvement_outlined),  activeIcon: Icon(Icons.self_improvement), label: 'Meditar'),
          ],
        ),
      ),
      floatingActionButton: _idx == 0
          ? FloatingActionButton(
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const StatsScreen())),
              backgroundColor: AppTheme.primary,
              child: const Icon(Icons.bar_chart, color: Colors.white),
            )
          : null,
    );
  }
}

class _DashboardTab extends StatelessWidget {
  const _DashboardTab();

  @override
  Widget build(BuildContext context) {
    final habits  = context.watch<HabitsProvider>();
    final goals   = context.watch<GoalsProvider>();
    final food    = context.watch<FoodProvider>();
    final auth    = context.watch<AuthProvider>();
    final now     = DateTime.now();
    final hour    = now.hour;
    final greeting = hour < 12 ? 'Buenos dias' : hour < 18 ? 'Buenas tardes' : 'Buenas noches';
    final name    = auth.user?.name ?? '';
    final calGoal = auth.user?.calorieGoal ?? 2000;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '$greeting, $name!',
                        style: Theme.of(context).textTheme.headlineLarge,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _showProfileSheet(context, auth),
                      child: Container(
                        width: 42, height: 42,
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppTheme.primary.withValues(alpha: 0.4)),
                        ),
                        child: const Icon(Icons.person,
                            color: AppTheme.primary, size: 22),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(DateFormat('EEEE, d MMMM').format(now),
                    style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 20),
                Row(children: [
                  Expanded(child: _MiniCard(
                    label: 'Racha',
                    value: '${habits.totalStreak} dias',
                    icon: Icons.local_fire_department,
                    color: AppTheme.coral,
                  )),
                  const SizedBox(width: 10),
                  Expanded(child: _MiniCard(
                    label: 'Calorias',
                    value: '${food.todayCalories}/$calGoal',
                    icon: Icons.restaurant,
                    color: AppTheme.accent,
                  )),
                ]),
                const SizedBox(height: 12),
                _DailyProgress(
                  completed: habits.todayCompleted,
                  total: habits.habits.length,
                ),
                const SizedBox(height: 20),
                Text('Habitos de hoy',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                ...habits.habits.take(4).map((h) => HabitTile(
                      habit: h,
                      onToggle: () =>
                          context.read<HabitsProvider>().toggleHabit(h.id),
                    )),
                const SizedBox(height: 20),
                Text('Mis objetivos',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                ...goals.activeGoals.take(2).map((g) => _GoalPreview(goal: g)),
                const SizedBox(height: 80),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  void _showProfileSheet(BuildContext context, AuthProvider auth) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.card,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64, height: 64,
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.15),
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.primary.withValues(alpha: 0.4)),
              ),
              child: const Icon(Icons.person, color: AppTheme.primary, size: 32),
            ),
            const SizedBox(height: 8),
            Text(auth.user?.name ?? '',
                style: Theme.of(ctx).textTheme.titleLarge),
            Text(auth.user?.email ?? '',
                style: Theme.of(ctx).textTheme.bodySmall),
            const SizedBox(height: 20),
            const Divider(color: Color(0xFF2D2D4E)),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.logout, size: 18),
                label: const Text('Cerrar sesion'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  side: const BorderSide(color: Colors.redAccent),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: () async {
                  await auth.logout();
                  if (ctx.mounted) {
                    Navigator.of(ctx).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                      (_) => false,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniCard extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color;

  const _MiniCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF2D2D4E)),
      ),
      child: Row(children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(
                      color: color.withValues(alpha: 0.8), fontSize: 11)),
              Text(value,
                  style: TextStyle(
                      color: color,
                      fontSize: 15,
                      fontWeight: FontWeight.w700),
                  overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
      ]),
    );
  }
}

class _DailyProgress extends StatelessWidget {
  final int completed, total;
  const _DailyProgress({required this.completed, required this.total});

  @override
  Widget build(BuildContext context) {
    final pct = total == 0 ? 0.0 : completed / total;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2D2D4E)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Progreso de hoy',
              style: Theme.of(context).textTheme.titleMedium),
          Text('$completed/$total',
              style: const TextStyle(
                  color: AppTheme.accent, fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: pct,
            backgroundColor: const Color(0xFF2D2D4E),
            valueColor:
                const AlwaysStoppedAnimation<Color>(AppTheme.accent),
            minHeight: 8,
          ),
        ),
      ]),
    );
  }
}

class _GoalPreview extends StatelessWidget {
  final dynamic goal;
  const _GoalPreview({required this.goal});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2D2D4E)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(goal.title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: goal.progress,
            backgroundColor: const Color(0xFF2D2D4E),
            valueColor:
                const AlwaysStoppedAnimation<Color>(AppTheme.primary),
            minHeight: 6,
          ),
        ),
        const SizedBox(height: 4),
        Text('${(goal.progress * 100).toInt()}%',
            style: const TextStyle(color: AppTheme.primary, fontSize: 12)),
      ]),
    );
  }
}
