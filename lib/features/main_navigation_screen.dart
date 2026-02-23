import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import 'dashboard/screens/dashboard_screen.dart';
import 'trading/screens/stock_list_screen.dart';
import 'trading/screens/trade_history_screen.dart';
import 'community/screens/feed_screen.dart';
import 'profile/screens/profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const StockListScreen(), 
    const TradeHistoryScreen(),
    const FeedScreen(),      
    const ProfileScreen(),   
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomAppBar(
        color: isDark ? AppColors.backgroundDark : const Color(0xFF1E212A),
        padding: EdgeInsets.zero,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(icon: Icons.dashboard, label: 'Home', index: 0),
              _buildNavItem(icon: Icons.show_chart, label: 'Market', index: 1),
              _buildNavItem(icon: Icons.history, label: 'History', index: 2),
              _buildNavItem(icon: Icons.people_outline, label: 'Community', index: 3),
              _buildNavItem(icon: Icons.person_outline, label: 'Profile', index: 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required String label, required int index}) {
    final isSelected = _currentIndex == index;
    final color = isSelected 
        ? AppColors.primary 
        : (Theme.of(context).brightness == Brightness.dark ? AppColors.textMutedDark : AppColors.textMutedLight);

    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _currentIndex = index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Active Tab Top Line Indicator
            Container(
              height: 3,
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF196EE6) : Colors.transparent, // Using specific primary blue from images
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(4)),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: color, size: 24),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    style: TextStyle(
                      color: color,
                      fontSize: 10,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
