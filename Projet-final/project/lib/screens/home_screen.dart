import 'package:flutter/material.dart';
import "../services/storage_service.dart";
import '../widgets/app_colors.dart';

class HomeScreen extends StatelessWidget {
  final StorageService storage;
  final VoidCallback? onReadTipPressed;

  const HomeScreen({
    super.key,
    required this.storage,
    this.onReadTipPressed,
  });
  @override
  Widget build(BuildContext context) {
    final profile = storage.profile;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? AppColors.cardDark : Colors.white;

    final waterProgress = (profile.currentWaterLiters / profile.targetWaterLiters).clamp(0.0, 1.0);
    final stepsProgress = (profile.currentSteps / profile.targetSteps).clamp(0.0, 1.0);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.primaryLight,
              child: Text(
                profile.name.isNotEmpty ? profile.name[0].toUpperCase() : 'A',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Bonjour,',
                  style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                ),
                Text(
                  profile.name,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Spacer(),
            Container(
              decoration: BoxDecoration(
                color: cardColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: IconButton(
                icon: const Icon(Icons.notifications_none_rounded, color: Colors.amber),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Rappel : Pensez à boire un verre d\'eau 💧')),
                  );
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'Aujourd\'hui',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                context: context,
                cardColor: cardColor,
                icon: Icons.water_drop,
                iconColor: Colors.lightBlue,
                valueText: '${profile.currentWaterLiters}L / ${profile.targetWaterLiters.toInt()}L',
                label: 'Hydratation',
                progress: waterProgress,
                onTap: () => storage.addWater(0.25),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _buildStatCard(
                context: context,
                cardColor: cardColor,
                icon: Icons.directions_walk,
                iconColor: AppColors.textSecondary,
                valueText: '${_formatSteps(profile.currentSteps)} pas',
                label: 'Podomètre',
                progress: stepsProgress,
                onTap: () => storage.addSteps(500),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: isDark ? AppColors.primary.withValues(alpha: 0.2) : AppColors.primaryLight,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'CONSEIL DU JOUR',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Un verre d\'eau dès le réveil aide à relancer le métabolisme et à bien démarrer la journée.',
                style: TextStyle(fontSize: 14, height: 1.4),
              ),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: onReadTipPressed,
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Lire la suite',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward, size: 16, color: AppColors.primary),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  Widget _buildStatCard({
    required BuildContext context,
    required Color cardColor,
    required IconData icon,
    required Color iconColor,
    required String valueText,
    required String label,
    required double progress,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(height: 14),
            Text(
              valueText,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6,
                backgroundColor: AppColors.primaryLight,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
  String _formatSteps(int steps) {
    final str = steps.toString();
    if (str.length <= 3) return str;
    return '${str.substring(0, str.length - 3)} ${str.substring(str.length - 3)}';
  }
}