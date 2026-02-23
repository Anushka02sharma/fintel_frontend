import 'package:flutter/material.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/widgets/glass_card.dart';

class StabilityCreditDialog extends StatelessWidget {
  final double lossAmount;
  final double availableStabilityWallet;

  const StabilityCreditDialog({
    super.key,
    required this.lossAmount,
    required this.availableStabilityWallet,
  });

  @override
  Widget build(BuildContext context) {
    final lossReduction = lossAmount > availableStabilityWallet ? availableStabilityWallet : lossAmount;
    final effectiveLoss = lossAmount - lossReduction;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: Colors.transparent,
      child: GlassCard(
        color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF1E293B) : Colors.white,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.secondaryTeal.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.shield, color: AppColors.secondaryTeal, size: 48),
            ),
            const SizedBox(height: 24),
            const Text(
              'Use Stability Credit?',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'You lost ₹${lossAmount.toStringAsFixed(2)} on this trade. Reduce the impact with your Stability Wallet.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textMutedLight),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.errorCoral.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.errorCoral.withValues(alpha: 0.2)),
              ),
              child: Column(
                children: [
                  _buildSummaryRow('Original Loss', '-₹${lossAmount.toStringAsFixed(2)}', Colors.red),
                  const SizedBox(height: 8),
                  _buildSummaryRow('Stability Protection', '+₹${lossReduction.toStringAsFixed(2)}', AppColors.secondaryTeal),
                  const Divider(height: 24),
                  _buildSummaryRow('Effective Loss', '-₹${effectiveLoss.toStringAsFixed(2)}', Colors.red, isBold: true),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => Navigator.pop(context, false), // Cancel
                    child: const Text('Take Loss'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.secondaryTeal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => Navigator.pop(context, true), // Confirm Use
                    child: const Text('Use Credits', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, Color valueColor, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
