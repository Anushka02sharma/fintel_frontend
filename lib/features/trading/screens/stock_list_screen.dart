import 'package:flutter/material.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/widgets/glass_card.dart';
import 'trade_form_screen.dart';
import '../../trading/widgets/stock_chart_widget.dart';
import 'package:fl_chart/fl_chart.dart';

class StockListScreen extends StatelessWidget {
  const StockListScreen({super.key});

  final List<Map<String, dynamic>> _mockStocks = const [
    {'symbol': 'RELIANCE', 'price': 2540.50, 'change': 1.2, 'history': [2500.0, 2520.0, 2510.0, 2530.0, 2540.50]},
    {'symbol': 'TCS', 'price': 3810.00, 'change': -0.5, 'history': [3850.0, 3840.0, 3820.0, 3830.0, 3810.00]},
    {'symbol': 'HDFC', 'price': 1640.20, 'change': 0.8, 'history': [1620.0, 1630.0, 1625.0, 1635.0, 1640.20]},
    {'symbol': 'INFY', 'price': 1420.75, 'change': -1.1, 'history': [1450.0, 1440.0, 1445.0, 1430.0, 1420.75]},
    {'symbol': 'ICICIBANK', 'price': 1050.30, 'change': 2.4, 'history': [1000.0, 1020.0, 1010.0, 1040.0, 1050.30]},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Market Watch', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _mockStocks.length,
        itemBuilder: (context, index) {
          final stock = _mockStocks[index];
          final isPositive = stock['change'] >= 0;
          
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TradeFormScreen(
                      symbol: stock['symbol'],
                      currentPrice: stock['price'],
                    ),
                  ),
                );
              },
              child: GlassCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          stock['symbol'].substring(0, 1),
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            stock['symbol'],
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          Text(
                            'NSE',
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: SizedBox(
                        height: 40,
                        child: StockChartWidget(
                          isPositive: isPositive,
                          dataSpots: (stock['history'] as List<double>)
                              .asMap()
                              .entries
                              .map((e) => FlSpot(e.key.toDouble(), e.value))
                              .toList(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '₹${stock['price']}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: isPositive ? AppColors.accentEmerald.withValues(alpha: 0.1) : AppColors.errorCoral.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '${isPositive ? '+' : ''}${stock['change']}%',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: isPositive ? AppColors.accentEmerald : AppColors.errorCoral,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
