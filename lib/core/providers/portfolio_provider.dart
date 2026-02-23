import 'package:flutter/foundation.dart';

class PortfolioPosition {
  final String symbol;
  final int quantity;
  final double averageCost;

  PortfolioPosition({
    required this.symbol,
    required this.quantity,
    required this.averageCost,
  });

  PortfolioPosition copyWith({
    String? symbol,
    int? quantity,
    double? averageCost,
  }) {
    return PortfolioPosition(
      symbol: symbol ?? this.symbol,
      quantity: quantity ?? this.quantity,
      averageCost: averageCost ?? this.averageCost,
    );
  }
}

class TradeRecord {
  final String symbol;
  final int quantity;
  final double price;
  final bool isBuy;
  final DateTime timestamp;

  TradeRecord({
    required this.symbol,
    required this.quantity,
    required this.price,
    required this.isBuy,
    required this.timestamp,
  });
}

class PortfolioState {
  double balance;
  final Map<String, PortfolioPosition> positions = {};
  final List<TradeRecord> tradeHistory = [];
  
  PortfolioState({required this.balance});

  List<PortfolioPosition> get positionsList => positions.values.toList();
}

class PortfolioProvider extends ChangeNotifier {
  // Global Toggle
  bool _isPaperMode = true; // default to paper for safety
  bool get isPaperMode => _isPaperMode;

  final PortfolioState _paperState = PortfolioState(balance: 100000.0);
  final PortfolioState _realState = PortfolioState(balance: 5000.0); // Simulated real starting balance

  PortfolioState get _activeState => _isPaperMode ? _paperState : _realState;

  void toggleMode(bool isPaper) {
    if (_isPaperMode != isPaper) {
      _isPaperMode = isPaper;
      notifyListeners();
    }
  }

  double get currentBalance => _activeState.balance;
  List<PortfolioPosition> get positions => _activeState.positionsList;
  List<TradeRecord> get tradeHistory => _activeState.tradeHistory;
  
  List<TradeRecord> get realTradeHistory => _realState.tradeHistory;
  List<TradeRecord> get paperTradeHistory => _paperState.tradeHistory;

  /// Total value of the active portfolio
  double getTotalPortfolioValue(Map<String, double> currentPrices) {
    double total = _activeState.balance;
    for (var pos in _activeState.positions.values) {
      final currentPrice = currentPrices[pos.symbol] ?? pos.averageCost;
      total += (pos.quantity * currentPrice);
    }
    return total;
  }

  /// Execute a trade in the active mode
  String executeTrade({
    required String symbol,
    required int quantity,
    required double price,
    required bool isBuy,
  }) {
    if (quantity <= 0) return 'Invalid quantity.';
    final totalCost = quantity * price;

    if (isBuy) {
      // Check funds
      if (_activeState.balance < totalCost) {
        return 'Insufficient funds. Need \$${totalCost.toStringAsFixed(2)} but only have \$${_activeState.balance.toStringAsFixed(2)}.';
      }

      // Execute buy
      _activeState.balance -= totalCost;
      final existingPos = _activeState.positions[symbol];

      if (existingPos != null) {
        // Calculate new average cost
        final totalOldCost = existingPos.quantity * existingPos.averageCost;
        final newTotalCost = totalOldCost + totalCost;
        final newQuantity = existingPos.quantity + quantity;
        final newAvgCost = newTotalCost / newQuantity;

        _activeState.positions[symbol] = existingPos.copyWith(
          quantity: newQuantity,
          averageCost: newAvgCost,
        );
      } else {
        _activeState.positions[symbol] = PortfolioPosition(
          symbol: symbol,
          quantity: quantity,
          averageCost: price,
        );
      }
    } else {
      // Check if they own enough
      final existingPos = _activeState.positions[symbol];
      if (existingPos == null || existingPos.quantity < quantity) {
        return 'Insufficient shares to sell. You own ${existingPos?.quantity ?? 0} shares.';
      }

      // Execute sell
      _activeState.balance += totalCost;
      final newQuantity = existingPos.quantity - quantity;

      if (newQuantity == 0) {
        _activeState.positions.remove(symbol);
      } else {
        _activeState.positions[symbol] = existingPos.copyWith(quantity: newQuantity);
      }
    }

    // Add to history
    _activeState.tradeHistory.insert(0, TradeRecord(
      symbol: symbol,
      quantity: quantity,
      price: price,
      isBuy: isBuy,
      timestamp: DateTime.now(),
    ));

    notifyListeners();
    return 'Success';
  }
}

