// lib/models/unified_debt_item.dart

import 'debt.dart';
import 'recurring_debt.dart';
import 'shared_debt/shared_debt.dart';

// Bu, ListView-da hansı növ elementin göstərildiyini müəyyən edir
enum DebtType { personal, shared, recurring }

class UnifiedDebtItem {
  final DebtType type;
  final dynamic data; // Debt, SharedDebt və ya RecurringDebt obyekti
  final DateTime createdAt; // Sıralama üçün ortaq tarix sahəsi

  UnifiedDebtItem({
    required this.type,
    required this.data,
    required this.createdAt,
  });

  factory UnifiedDebtItem.fromPersonalDebt(Debt debt) {
    return UnifiedDebtItem(
      type: DebtType.personal,
      data: debt,
      createdAt: DateTime.parse(debt.createdAt),
    );
  }

  factory UnifiedDebtItem.fromSharedDebt(SharedDebt debt) {
    return UnifiedDebtItem(
      type: DebtType.shared,
      data: debt,
      createdAt: debt.requestExpiryTime ?? DateTime.now(), // Təxmini sıralama üçün
    );
  }

  factory UnifiedDebtItem.fromRecurringDebt(RecurringDebt debt) {
    return UnifiedDebtItem(
      type: DebtType.recurring,
      data: debt,
      createdAt: debt.createdAt,
    );
  }
}
