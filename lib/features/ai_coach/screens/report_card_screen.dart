import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/glass_card.dart';

class ReportCardScreen extends StatelessWidget {
  final Map<String, dynamic> aiFeedback;

  const ReportCardScreen({
    super.key,
    required this.aiFeedback,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final riskScore = aiFeedback['riskScore'] ?? 5; // 1-10
    final Color riskColor = riskScore < 4 
        ? AppColors.accentEmerald 
        : riskScore < 8 ? Colors.orange : AppColors.errorCoral;

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Trade Report', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Risk Meter Graph
            GlassCard(
              child: Column(
                children: [
                  const Text('Risk Score', style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 16),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        height: 120,
                        width: 120,
                        child: CircularProgressIndicator(
                          value: riskScore / 10,
                          strokeWidth: 12,
                          backgroundColor: isDark ? Colors.white12 : Colors.black12,
                          color: riskColor,
                        ),
                      ),
                      Text(
                        '$riskScore/10',
                        style: theme.textTheme.displayLarge?.copyWith(
                          color: riskColor,
                          fontSize: 28,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Risk Profile: ${riskScore < 4 ? 'Conservative' : riskScore < 8 ? 'Moderate' : 'Aggressive'}',
                    style: TextStyle(color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight),
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Strengths
            _buildFeedbackSection(
              title: 'Strengths',
              content: aiFeedback['strengths'] ?? 'No strengths identified.',
              icon: Icons.thumb_up,
              color: AppColors.accentEmerald,
              isDark: isDark,
            ),
            const SizedBox(height: 16),

            // Mistakes
            _buildFeedbackSection(
              title: 'Mistakes',
              content: aiFeedback['mistakes'] ?? 'No major mistakes identified.',
              icon: Icons.error_outline,
              color: AppColors.errorCoral,
              isDark: isDark,
            ),
            const SizedBox(height: 16),

            // Suggestions
            _buildFeedbackSection(
              title: 'Improvement Suggestions',
              content: aiFeedback['improvement'] ?? 'Keep practicing!',
              icon: Icons.lightbulb_outline,
              color: AppColors.primary,
              isDark: isDark,
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedbackSection({
    required String title,
    required String content,
    required IconData icon,
    required Color color,
    required bool isDark,
  }) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: color,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  content,
                  style: const TextStyle(height: 1.5),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
