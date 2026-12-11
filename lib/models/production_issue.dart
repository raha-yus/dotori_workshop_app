// 제작이 어려운 사유와 판매자가 제안한 대안을 주문별로 보관합니다.
class ProductionIssue {
  final String issueId;
  final String orderId;
  final String reason;
  final String alternative;
  final String sellerId;
  final DateTime createdAt;

  const ProductionIssue({
    required this.issueId,
    required this.orderId,
    required this.reason,
    required this.alternative,
    required this.sellerId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'issueId': issueId,
    'orderId': orderId,
    'reason': reason,
    'alternative': alternative,
    'sellerId': sellerId,
    'createdAt': createdAt.toIso8601String(),
  };

  factory ProductionIssue.fromMap(Map<String, dynamic> map) => ProductionIssue(
    issueId: map['issueId']?.toString() ?? '',
    orderId: map['orderId']?.toString() ?? '',
    reason: map['reason']?.toString() ?? '',
    alternative: map['alternative']?.toString() ?? '',
    sellerId: map['sellerId']?.toString() ?? '',
    createdAt: DateTime.parse(map['createdAt'].toString()),
  );
}
