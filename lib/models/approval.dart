// 구매자의 디자인 시안 및 완성품 승인 정보를 관리하는 데이터 모델 파일입니다.
// 어떤 자료를 누가 언제 승인했는지 기록합니다.

class Approval {
  // 승인 기록 ID
  final String approvalId;

  // 승인이 연결된 주문 ID
  final String orderId;

  // 승인 대상 자료 ID
  final String attachmentId;

  // 승인 유형 (디자인 시안 또는 완성품)
  final String approvalType;

  // 승인한 사용자
  final String approvedBy;

  // 승인 시간
  final DateTime approvedAt;

  // 승인 데이터를 생성하는 생성자
  Approval({
    required this.approvalId,
    required this.orderId,
    required this.attachmentId,
    required this.approvalType,
    required this.approvedBy,
    required this.approvedAt,
  });
}

// 참고: 디자인 시안 승인과 완성품 승인은 서로 다른 과정입니다.
// 각각의 승인 기록을 별도로 관리해야 합니다.