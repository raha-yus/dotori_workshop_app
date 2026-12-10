
 // 주문 진행 상태의 변경 이력을 관리하는 데이터 모델 파일입니다.
 // 주문이 어떤 단계를 거쳐 현재 상태에 도달했는지 기록합니다.

class StatusHistory {
  // 상태 이력 ID
  final String historyId;

  // 상태 이력이 연결된 주문 ID
  final String orderId;

  // 변경 전 주문 상태
  final String previousStatus;

  // 변경 후 주문 상태
  final String newStatus;

  // 상태를 변경한 사용자 ID
  final String changedBy;

  // 상태 변경 시간
  final DateTime changedAt;

  // 상태 변경 관련 설명
  final String description;

  // 상태 변경 이력 데이터를 생성하는 생성자
  StatusHistory({
    required this.historyId,
    required this.orderId,
    required this.previousStatus,
    required this.newStatus,
    required this.changedBy,
    required this.changedAt,
    this.description = '',
  });

  // 상태 이력 데이터를 Map 형태로 변환합니다.
  Map<String, dynamic> toMap() {
    return {
      'historyId': historyId,
      'orderId': orderId,
      'previousStatus': previousStatus,
      'newStatus': newStatus,
      'changedBy': changedBy,
      'changedAt': changedAt.toIso8601String(),
      'description': description,
    };
  }

  // Map 데이터를 StatusHistory 객체로 변환합니다.
  factory StatusHistory.fromMap(Map<String, dynamic> map) {
    return StatusHistory(
      historyId: map['historyId']?.toString() ?? '',
      orderId: map['orderId']?.toString() ?? '',
      previousStatus: map['previousStatus']?.toString() ?? '',
      newStatus: map['newStatus']?.toString() ?? '',
      changedBy: map['changedBy']?.toString() ?? '',
      changedAt: DateTime.parse(map['changedAt'].toString()),
      description: map['description']?.toString() ?? '',
    );
  }
}

// 참고: 현재 주문 상태는 order.dart에서 관리하고,
// 상태가 변경된 과거 기록은 이 파일에서 별도로 관리합니다.
// 상태 변경 시 새로운 StatusHistory 객체를 생성하여 기록합니다.
