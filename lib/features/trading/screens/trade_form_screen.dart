import 'package:flutter/material.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/widgets/primary_button.dart';
import '../../../../../core/widgets/glass_card.dart';
import 'package:provider/provider.dart';
import '../../../../../core/providers/portfolio_provider.dart';

class TradeFormScreen extends StatefulWidget {
  final String symbol;
  final double currentPrice;

  const TradeFormScreen({
    super.key,
    required this.symbol,
    required this.currentPrice,
  });

  @override
  State<TradeFormScreen> createState() => _TradeFormScreenState();
}

class _TradeFormScreenState extends State<TradeFormScreen> {
  final _quantityController = TextEditingController(text: '1');
  bool _isBuy = true;

  double get _totalCost {
    final qty = int.tryParse(_quantityController.text) ?? 0;
    return qty * widget.currentPrice;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.symbol, style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Consumer<PortfolioProvider>(
          builder: (context, portfolio, child) {
            final isPaper = portfolio.isPaperMode;
            
            return Column(
              children: [
                if (isPaper)
                  Container(
                    margin: const EdgeInsets.only(bottom: 24),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D9488).withValues(alpha: 0.1),
                      border: Border.all(color: const Color(0xFF0D9488)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.science_outlined, color: Color(0xFF0D9488), size: 16),
                        const SizedBox(width: 8),
                        const Text(
                          'Paper Trading Mode',
                          style: TextStyle(
                            color: Color(0xFF0D9488),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                // Price Display
                Center(
              child: Column(
                children: [
                  Text(
                    '₹${widget.currentPrice}',
                    style: theme.textTheme.displayLarge?.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  Text(
                    'Current Market Price',
                    style: TextStyle(
                      color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),

            // Buy/Sell Toggle
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _isBuy = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: _isBuy ? AppColors.accentEmerald : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _isBuy ? AppColors.accentEmerald : (isDark ? Colors.white24 : Colors.black12),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Buy',
                          style: TextStyle(
                            color: _isBuy ? Colors.white : (isDark ? Colors.white : Colors.black),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _isBuy = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        color: !_isBuy ? AppColors.errorCoral : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: !_isBuy ? AppColors.errorCoral : (isDark ? Colors.white24 : Colors.black12),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Sell',
                          style: TextStyle(
                            color: !_isBuy ? Colors.white : (isDark ? Colors.white : Colors.black),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Order Details
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quantity',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Estimated Cost',
                        style: TextStyle(
                          color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                        ),
                      ),
                      Text(
                        '₹${_totalCost.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isPaper ? 'Virtual Balance' : 'Available Balance',
                        style: TextStyle(
                          color: isDark ? AppColors.textMutedDark : AppColors.textMutedLight,
                        ),
                      ),
                      Text(
                        '₹${portfolio.currentBalance.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Confirm Button
            SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                label: 'Confirm ${_isBuy ? 'Buy' : 'Sell'}',
                color: _isBuy ? AppColors.accentEmerald : AppColors.errorCoral,
                onPressed: () {
                  final qty = int.tryParse(_quantityController.text) ?? 0;
                  if (qty <= 0) return;

                  final provider = Provider.of<PortfolioProvider>(context, listen: false);
                  final resultMessage = provider.executeTrade(
                    symbol: widget.symbol,
                    quantity: qty,
                    price: widget.currentPrice,
                    isBuy: _isBuy,
                  );

                  if (resultMessage == 'Success') {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Order Confirmed: ${_isBuy ? 'Bought' : 'Sold'} $qty ${widget.symbol}'),
                        backgroundColor: AppColors.accentEmerald,
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(resultMessage),
                        backgroundColor: AppColors.errorCoral,
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        );
      },
      ),
      ),
    );
  }
}
