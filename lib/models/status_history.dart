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

  // 상태를 변경한 사용자
  final String changedBy;

  // 상태 변경 시간
  final DateTime changedAt;

  // 상태 변경 이력 데이터를 생성하는 생성자
  StatusHistory({
    required this.historyId,
    required this.orderId,
    required this.previousStatus,
    required this.newStatus,
    required this.changedBy,
    required this.changedAt,
  });
}

// 참고: 현재 주문 상태는 order.dart에서 관리하고,
// 상태가 변경된 과거 기록은 이 파일에서 별도로 관리합니다.