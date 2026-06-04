import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/food_provider.dart';
import '../providers/auth_provider.dart';

class FoodScreen extends StatelessWidget {
  const FoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final food    = context.watch<FoodProvider>();
    final calGoal = context.watch<AuthProvider>().user?.calorieGoal ?? 2000;
    final pct     = (food.todayCalories / calGoal).clamp(0.0, 1.0);
    final color   = pct > 0.9 ? AppTheme.coral : pct > 0.7 ? AppTheme.amber : AppTheme.accent;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Nutrición', style: Theme.of(context).textTheme.headlineLarge),
                    IconButton(
                      onPressed: () => _showAddFood(context),
                      icon: const Icon(Icons.add_circle, color: AppTheme.primary, size: 28),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppTheme.card,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF2D2D4E)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Calorías hoy',
                                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
                              Text('${food.todayCalories}',
                                  style: TextStyle(color: color, fontSize: 32, fontWeight: FontWeight.w700)),
                              Text('de $calGoal kcal',
                                  style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                            ],
                          ),
                          SizedBox(
                            width: 80,
                            height: 80,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                CircularProgressIndicator(
                                  value: pct,
                                  strokeWidth: 8,
                                  backgroundColor: const Color(0xFF2D2D4E),
                                  valueColor: AlwaysStoppedAnimation<Color>(color),
                                ),
                                Text('${(pct * 100).toInt()}%',
                                    style: TextStyle(
                                        color: color, fontSize: 14, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(child: _MacroChip(label: 'Proteínas', value: food.todayProteins, unit: 'g', color: const Color(0xFF7F77DD))),
                          const SizedBox(width: 8),
                          Expanded(child: _MacroChip(label: 'Carbos',    value: food.todayCarbs,    unit: 'g', color: const Color(0xFFEF9F27))),
                          const SizedBox(width: 8),
                          Expanded(child: _MacroChip(label: 'Grasas',    value: food.todayFats,     unit: 'g', color: const Color(0xFFD85A30))),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                ...food.byMeal.entries.map((e) {
                  if (e.value.isEmpty) return const SizedBox.shrink();
                  final mealCals = e.value.fold<int>(0, (s, x) => s + x.calories);
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            Text(_mealIcon(e.key), style: const TextStyle(fontSize: 18)),
                            const SizedBox(width: 8),
                            Text(e.key, style: Theme.of(context).textTheme.titleMedium),
                            const Spacer(),
                            Text('$mealCals kcal',
                                style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
                          ],
                        ),
                      ),
                      ...e.value.map((f) => _FoodTile(
                            name:     f.name,
                            calories: f.calories,
                            proteins: f.proteins,
                            carbs:    f.carbs,
                            fats:     f.fats,
                            onDelete: () => food.deleteEntry(f.id),
                          )),
                    ],
                  );
                }),
                const SizedBox(height: 80),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  String _mealIcon(String meal) {
    switch (meal) {
      case 'Desayuno': return '\u{1F305}';
      case 'Almuerzo': return '\u{2600}\u{FE0F}';
      case 'Cena':     return '\u{1F319}';
      default:         return '\u{1F34E}';
    }
  }

  void _showAddFood(BuildContext context) {
    final nameCtrl = TextEditingController();
    final calCtrl  = TextEditingController();
    final protCtrl = TextEditingController();
    final carbCtrl = TextEditingController();
    final fatCtrl  = TextEditingController();
    String meal = 'Desayuno';
    const meals = ['Desayuno', 'Almuerzo', 'Cena', 'Snack'];

    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.card,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
            left: 20, right: 20, top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Agregar alimento', style: Theme.of(ctx).textTheme.titleLarge),
              const SizedBox(height: 14),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nombre del alimento',
                  prefixIcon: Icon(Icons.fastfood_outlined),
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: meal,
                decoration: const InputDecoration(
                  labelText: 'Tiempo de comida',
                  prefixIcon: Icon(Icons.access_time_outlined),
                ),
                dropdownColor: AppTheme.card,
                items: meals
                    .map((m) => DropdownMenuItem<String>(value: m, child: Text(m)))
                    .toList(),
                onChanged: (v) => set(() => meal = v!),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: calCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Calorías (kcal)',
                  prefixIcon: Icon(Icons.local_fire_department_outlined),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(child: TextField(controller: protCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Proteínas (g)'))),
                  const SizedBox(width: 8),
                  Expanded(child: TextField(controller: carbCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Carbos (g)'))),
                  const SizedBox(width: 8),
                  Expanded(child: TextField(controller: fatCtrl,  keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Grasas (g)'))),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (nameCtrl.text.isNotEmpty && calCtrl.text.isNotEmpty) {
                      context.read<FoodProvider>().addEntry(
                        nameCtrl.text.trim(),
                        meal,
                        int.tryParse(calCtrl.text)    ?? 0,
                        double.tryParse(protCtrl.text) ?? 0,
                        double.tryParse(carbCtrl.text) ?? 0,
                        double.tryParse(fatCtrl.text)  ?? 0,
                      );
                      Navigator.pop(ctx);
                    }
                  },
                  child: const Text('Agregar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MacroChip extends StatelessWidget {
  final String label, unit;
  final double value;
  final Color  color;
  const _MacroChip({required this.label, required this.value, required this.unit, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Text('${value.toStringAsFixed(1)}$unit',
              style: TextStyle(color: color, fontSize: 15, fontWeight: FontWeight.w700)),
          Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
        ],
      ),
    );
  }
}

class _FoodTile extends StatelessWidget {
  final String name;
  final int    calories;
  final double proteins, carbs, fats;
  final VoidCallback onDelete;

  const _FoodTile({
    required this.name,
    required this.calories,
    required this.proteins,
    required this.carbs,
    required this.fats,
    required this.onDelete,
    
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2D2D4E)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: Theme.of(context).textTheme.titleMedium),
                Text(
                  'P:${proteins.toStringAsFixed(0)}g  C:${carbs.toStringAsFixed(0)}g  G:${fats.toStringAsFixed(0)}g',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Text('$calories kcal',
              style: const TextStyle(
                  color: AppTheme.accent, fontWeight: FontWeight.w600, fontSize: 13)),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.delete_outline, size: 18, color: AppTheme.textMuted),
            onPressed: onDelete,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}


