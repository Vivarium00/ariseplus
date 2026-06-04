import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/meditation_provider.dart';

class MeditationScreen extends StatelessWidget {
  const MeditationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<MeditationProvider>();
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Meditacion', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 4),
            Text('Encuentra tu calma interior',
                style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 20),
            if (p.isRunning) ...[
              _ActiveTimer(p: p),
              const SizedBox(height: 20),
            ],
            Row(children: [
              Expanded(child: _StatBox(
                  label: 'Minutos', value: '${p.totalMinutes}',
                  color: AppTheme.primary)),
              const SizedBox(width: 10),
              Expanded(child: _StatBox(
                  label: 'Sesiones', value: '${p.sessionsCompleted}',
                  color: AppTheme.accent)),
            ]),
            const SizedBox(height: 20),
            Text('Sesiones disponibles',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
              ),
              itemCount: MeditationProvider.sessions.length,
              itemBuilder: (_, i) {
                final s        = MeditationProvider.sessions[i];
                final isActive = p.activeSessionId == s.id;
                return GestureDetector(
                  onTap: () => !p.isRunning ? p.startSession(s) : null,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppTheme.accent.withValues(alpha: 0.15)
                          : AppTheme.card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isActive
                            ? AppTheme.accent
                            : const Color(0xFF2D2D4E),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(_sessionIcon(s.id),
                              color: AppTheme.primary, size: 22),
                        ),
                        const Spacer(),
                        Text(
                          s.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '${s.durationMinutes} min',
                          style: const TextStyle(
                              color: AppTheme.accent, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  IconData _sessionIcon(String id) {
    switch (id) {
      case '1': return Icons.air;
      case '2': return Icons.wb_sunny_outlined;
      case '3': return Icons.self_improvement;
      case '4': return Icons.track_changes;
      case '5': return Icons.bedtime_outlined;
      case '6': return Icons.favorite_outline;
      default:  return Icons.spa_outlined;
    }
  }
}

class _ActiveTimer extends StatelessWidget {
  final MeditationProvider p;
  const _ActiveTimer({required this.p});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.accent.withValues(alpha: 0.3)),
      ),
      child: Column(children: [
        const Text('En meditacion',
            style: TextStyle(color: AppTheme.accent, fontSize: 14)),
        const SizedBox(height: 16),
        SizedBox(
          width: 120,
          height: 120,
          child: Stack(alignment: Alignment.center, children: [
            CircularProgressIndicator(
              value: p.progress,
              strokeWidth: 6,
              backgroundColor: const Color(0xFF2D2D4E),
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppTheme.accent),
            ),
            Text(
              p.timeDisplay,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ]),
        ),
        const SizedBox(height: 16),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          ElevatedButton.icon(
            onPressed: p.togglePause,
            icon: Icon(p.isPaused ? Icons.play_arrow : Icons.pause),
            label: Text(p.isPaused ? 'Continuar' : 'Pausar'),
          ),
          const SizedBox(width: 12),
          OutlinedButton(
            onPressed: p.stopSession,
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.textSecondary,
              side: const BorderSide(color: Color(0xFF2D2D4E)),
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            child: const Text('Detener'),
          ),
        ]),
      ]),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label, value;
  final Color color;
  const _StatBox(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(children: [
        Text(value,
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.w700, color: color)),
        Text(label,
            style:
                const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
      ]),
    );
  }
}
