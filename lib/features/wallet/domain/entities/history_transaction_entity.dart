class HistoryTransactionEntity {
  final DateTime? date;
  final List<Map<String, dynamic>>? transactions;

  HistoryTransactionEntity({required this.date, required this.transactions});

  @override
  String toString() {
    return 'HistoryTransactionEntity(date: $date, transactions: $transactions)';
  }
}
