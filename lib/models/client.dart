class Client {
  final String id;
  final String name;
  final String faculty;
  final String responsible;
  final double budgetAllocated;
  final double budgetSpent;
  final int activeRequests;

  const Client({
    required this.id,
    required this.name,
    required this.faculty,
    required this.responsible,
    required this.budgetAllocated,
    required this.budgetSpent,
    required this.activeRequests,
  });

  double get budgetRemaining => budgetAllocated - budgetSpent;
  double get budgetPercentSpent =>
      budgetAllocated == 0 ? 0 : (budgetSpent / budgetAllocated).clamp(0, 1);
}
