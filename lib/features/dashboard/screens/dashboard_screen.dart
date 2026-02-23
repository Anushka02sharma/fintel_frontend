import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/providers/portfolio_provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    // Gradient for the portfolio chart line
    final List<Color> chartColors = [
      const Color(0xFF8B5CF6), // Tailwind Purple 500
      const Color(0xFF8B5CF6), 
    ];

    return Container(
      decoration: BoxDecoration(
        gradient: isDark ? const RadialGradient(
          center: Alignment.topCenter,
          radius: 1.5,
          colors: [
            Color(0xFF0F172A), // slate-900
            Color(0xFF0A0E17), // app-bg
            Colors.black,
          ],
          stops: [0.0, 0.5, 1.0],
        ) : null,
        color: !isDark ? AppColors.backgroundLight : null,
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Fintel',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, letterSpacing: 1.2),
          ),
          backgroundColor: isDark ? const Color(0xFF0A0E17).withValues(alpha: 0.95) : Colors.white.withValues(alpha: 0.95),
          elevation: 0,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1.0),
            child: Container(
              color: isDark ? const Color(0xFF1F2937) : Colors.black12,
              height: 1.0,
            ),
          ),
        ),
        body: Consumer<PortfolioProvider>(
          builder: (context, portfolio, child) {
            final isPaper = portfolio.isPaperMode;
            // Subtly shift background color if in paper mode
            final paperColorFilter = isPaper && isDark ? const Color(0xFF0F172A).withValues(alpha: 0.8) : Colors.transparent;

            return Container(
              color: paperColorFilter,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Ticker Tape
                    _buildTickerTape(isDark),
                    const SizedBox(height: 16),
                    
                    // Mode Toggle
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1E293B) : Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => portfolio.toggleMode(false),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                    color: !isPaper ? AppColors.primary : Colors.transparent,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Real Trading',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: !isPaper ? Colors.white : (isDark ? Colors.grey : Colors.black54),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => portfolio.toggleMode(true),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: BoxDecoration(
                                    color: isPaper ? const Color(0xFF0D9488) : Colors.transparent, // Teal tone for paper
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Paper Trading',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: isPaper ? Colors.white : (isDark ? Colors.grey : Colors.black54),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
            
                  // Portfolio Chart Card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: _buildPortfolioCard(theme, chartColors, isDark, portfolio),
                  ),
            
            const SizedBox(height: 24),
            
            // Your Assets Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your Assets',
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.chevron_right, color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight),
                ],
              ),
            ),
            const SizedBox(height: 12),
            
                  // Horizontal Assets List
                  SizedBox(
                    height: 240,
                    child: Builder(
                      builder: (context) {
                        final positions = portfolio.positions;
                        if (positions.isEmpty) {
                          return Center(
                            child: Text(
                              isPaper
                                  ? 'No paper assets yet.\nStart practicing your trades!'
                                  : 'No real assets yet.\nFund your account to start trading.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                              ),
                            ),
                          );
                        }

                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          itemCount: positions.length,
                          itemBuilder: (context, index) {
                            final pos = positions[index];
                            final currentPrice = 150.0; // Mock current price
                            final totalValue = pos.quantity * currentPrice;
                            // Mock percentage change
                            final isPositive = true;
                            final change = '+1.5%';

                            return _buildAssetCard(
                              title: pos.symbol,
                              value: '\$${totalValue.toStringAsFixed(2)}',
                              change: change,
                              shares: '${pos.quantity} shares',
                              isPositive: isPositive,
                              imageUrl: 'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?q=80&w=400&auto=format&fit=crop',
                              isDark: isDark,
                            );
                          },
                        );
                      }
                    ),
                  ),
            
            const SizedBox(height: 24),
            
            // Market Overview Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Market Overview',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            
            // Market Overview Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: _buildMarketOverviewCard(
                      title: 'Top Gainers',
                      bars: _generateBars(true),
                      gradient: const [Color(0xFF00B4DB), Color(0xFF00E676)],
                      isDark: isDark,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildMarketOverviewCard(
                      title: 'Top Losers',
                      bars: _generateBars(false),
                      gradient: const [Color(0xFFFF8A65), Color(0xFFFF5252)],
                      isDark: isDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTickerTape(bool isDark) {
    final textColor = isDark ? const Color(0xFF4B5563) : AppColors.textMutedLight; // text-gray-600
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF111623) : Colors.white,
        border: Border(
          bottom: BorderSide(
            color: isDark ? const Color(0xFF1F2937) : Colors.black12,
          ),
        )
      ),
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildTickerItem('S&P 500', '+1.2%', true, isDark ? Colors.white : Colors.black),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text('|', style: TextStyle(color: textColor, fontSize: 13)),
          ),
          _buildTickerItem('BTC', '+3.5%', true, isDark ? Colors.white : Colors.black),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text('|', style: TextStyle(color: textColor, fontSize: 13)),
          ),
          _buildTickerItem('ETH', '+2.1%', true, isDark ? Colors.white : Colors.black),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text('|', style: TextStyle(color: textColor, fontSize: 13)),
          ),
          _buildTickerItem('AAPL', '-0.5%', false, isDark ? Colors.white : Colors.black),
        ],
      ),
    );
  }

  Widget _buildTickerItem(String symbol, String change, bool isGain, Color baseColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(symbol, style: TextStyle(color: baseColor, fontSize: 13)),
          const SizedBox(width: 4),
          Text(
            change,
            style: TextStyle(
              color: isGain ? const Color(0xFF2ECC71) : const Color(0xFFE74C3C),
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPortfolioCard(ThemeData theme, List<Color> gradientColors, bool isDark, PortfolioProvider portfolio) {
    // We are simulating current market prices. In reality, this would be live data mapping to their positions.
    final mockCurrentPrices = {
      'AAPL': 150.0,
      'TSLA': 200.0,
      'NVDA': 450.0,
    };
    final liveTotalValue = portfolio.getTotalPortfolioValue(mockCurrentPrices);
    // Simple mock change: say the portfolio went up 1.63% from cost basis (this would normally be calculated properly)
    final changeLabel = '+\$${(liveTotalValue * 0.0163).toStringAsFixed(2)} (1.63%)';
    
    return Container(
      height: 256, // h-64
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark ? [
            const Color(0xFF1E293B).withValues(alpha: 0.7), 
            const Color(0xFF0F172A).withValues(alpha: 0.9)
          ] : [Colors.white, Colors.white],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.black12,
        ),
        boxShadow: [
          BoxShadow(
             color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 24,
            offset: const Offset(0, 10),
          )
        ]
      ),
      child: Stack(
        children: [
          // SVG Chart Content Bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 128, // h-32
            child: IgnorePointer(
              child: _buildChart(gradientColors),
            ),
          ),
          
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          Padding(
            padding: const EdgeInsets.only(left: 20.0, top: 20.0, right: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Portfolio Value',
                  style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 4),
                Text(
                  '\$${liveTotalValue.toStringAsFixed(2)}',
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      changeLabel,
                      style: TextStyle(
                        color: Color(0xFF2ECC71),
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      )
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Today',
                      style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
                    )
                  ],
                ),
              ],
            ),
          ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChart(List<Color> gradientColors) {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: const [
              FlSpot(0, 1),
              FlSpot(1, 1.5),
              FlSpot(2, 1.2),
              FlSpot(3, 2.8),
              FlSpot(4, 2.2),
              FlSpot(5, 3.5),
              FlSpot(6, 3.2),
              FlSpot(7, 4.5),
              FlSpot(8, 6.0), // End spot
            ],
            isCurved: true,
            gradient: LinearGradient(colors: gradientColors),
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              checkToShowDot: (spot, barData) => spot.x == 8, // Only show last dot
              getDotPainter: (spot, percent, barData, index) =>
                  FlDotCirclePainter(
                radius: 6, // 6px based on circle r=6
                color: Colors.white,
                strokeWidth: 4,
                strokeColor: const Color(0xFF8B5CF6).withValues(alpha: 0.5),
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF8B5CF6).withValues(alpha: 0.6),
                  const Color(0xFF8B5CF6).withValues(alpha: 0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
        lineTouchData: const LineTouchData(enabled: false), // Disable touch for overview
      ),
    );
  }

  Widget _buildAssetCard({
    required String title,
    required String value,
    required String change,
    required String shares,
    required bool isPositive,
    required String imageUrl,
    required bool isDark,
  }) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16.0),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF151B2B) : Colors.white, // card-bg
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? const Color(0xFF1F2937) : Colors.black12, width: 1), // border-gray-800
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top Image Half
          Expanded(
            flex: 5,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                // Pill inside image
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E212A).withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isPositive ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                          color: isPositive ? const Color(0xFF2ECC71) : const Color(0xFFE74C3C),
                          size: 16,
                        ),
                        Text(
                          change.replaceAll('+', '').replaceAll('-', ''),
                          style: TextStyle(
                            color: isPositive ? const Color(0xFF2ECC71) : const Color(0xFFE74C3C),
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Bottom Info Half
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    '$value | $shares',
                    style: TextStyle(
                      color: isDark ? const Color(0xFF9CA3AF) : AppColors.textMutedLight,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // View Button
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.textMutedDark.withValues(alpha: 0.3)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'View',
                        style: TextStyle(
                          color: AppColors.textMutedDark,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarketOverviewCard({
    required String title,
    required List<double> bars,
    required List<Color> gradient,
    required bool isDark,
  }) {
    return Container(
      height: 140,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF151B2B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? const Color(0xFF1F2937) : Colors.black12, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
              ),
              const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: bars.map((height) {
                return Container(
                  width: 8,
                  height: height * 70, // Max height roughly 70
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: gradient,
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                        color: gradient.last.withValues(alpha: 0.3),
                        blurRadius: 4,
                        offset: const Offset(0, 0),
                      )
                    ]
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  List<double> _generateBars(bool ascending) {
    if (ascending) {
      return [0.2, 0.4, 0.3, 0.6, 0.5, 0.8, 1.0];
    } else {
      return [1.0, 0.8, 0.5, 0.6, 0.4, 0.3, 0.2];
    }
  }
}
