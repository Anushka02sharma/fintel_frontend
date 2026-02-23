import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/glass_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isPublic = true;
  
  // Mock Data
  final int _totalTrades = 42;
  final double _winRatio = 64.5;
  final int _xp = 1850;
  final int _level = 4;
  final double _stabilityWallet = 2450.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trader Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // User Meta
            Center(
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.primary, width: 2),
                        ),
                        child: const Icon(Icons.person, size: 50, color: AppColors.primary),
                      ),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.accentEmerald,
                          shape: BoxShape.circle,
                          border: Border.all(color: isDark ? AppColors.surfaceDark : Colors.white, width: 2),
                        ),
                        child: Text(
                          'L$_level',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Alex Thompson',
                    style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    _isPublic ? 'Public Trader' : 'Private Profile',
                    style: TextStyle(
                      color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Profile Toggles
            GlassCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Public Profile',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  Switch(
                    value: _isPublic,
                    onChanged: (val) {
                      setState(() {
                        _isPublic = val;
                      });
                    },
                    activeThumbColor: AppColors.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Base Stats
            Row(
              children: [
                Expanded(
                  child: _buildStatWidget('Win Ratio', '$_winRatio%', isDark, color: AppColors.accentEmerald),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatWidget('Total Trades', '$_totalTrades', isDark, color: AppColors.primary),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatWidget('Total XP', '$_xp', isDark, color: Colors.orange),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatWidget('Stability', '₹${_stabilityWallet.toInt()}', isDark, color: AppColors.secondaryTeal),
                ),
              ],
            ),
            
            const SizedBox(height: 48),
            // Chart Placeholder
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Profit History',
                style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            GlassCard(
              child: SizedBox(
                height: 200,
                child: Center(
                  child: Text(
                    '[ Trading Performance Chart ]',
                    style: TextStyle(color: isDark ? Colors.white38 : Colors.black38),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildStatWidget(String title, String value, bool isDark, {required Color color}) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.circle, size: 12, color: color),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
