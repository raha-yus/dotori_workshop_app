
// 구매자의 디자인 시안 및 완성품 승인 정보를 관리하는 데이터 모델 파일입니다.
// 어떤 자료를 누가 언제 승인하거나 수정 요청했는지 기록합니다.

class Approval {
  // 승인 기록 ID
  final String approvalId;

  // 승인이 연결된 주문 ID
  final String orderId;

  // 승인 대상 유형 (proposal 또는 attachment)
  final String targetType;

  // 승인 대상 ID (시안 ID 또는 첨부 자료 ID)
  final String targetId;

  // 승인 유형 (디자인 시안 또는 완성품)
  final String approvalType;

  // 승인 상태 (approved 또는 revisionRequested)
  final String approvalStatus;

  // 승인 또는 수정 요청을 한 사용자 ID
  final String approvedBy;

  // 승인 또는 수정 요청 관련 설명
  final String comment;

  // 승인 또는 수정 요청 시간
  final DateTime approvedAt;

  // 승인 데이터를 생성하는 생성자
  Approval({
    required this.approvalId,
    required this.orderId,
    required this.targetType,
    required this.targetId,
    required this.approvalType,
    required this.approvalStatus,
    required this.approvedBy,
    this.comment = '',
    required this.approvedAt,
  });

  // 승인 데이터를 Map 형태로 변환합니다.
  Map<String, dynamic> toMap() {
    return {
      'approvalId': approvalId,
      'orderId': orderId,
      'targetType': targetType,
      'targetId': targetId,
      'approvalType': approvalType,
      'approvalStatus': approvalStatus,
      'approvedBy': approvedBy,
      'comment': comment,
      'approvedAt': approvedAt.toIso8601String(),
    };
  }

  // Map 데이터를 Approval 객체로 변환합니다.
  factory Approval.fromMap(Map<String, dynamic> map) {
    return Approval(
      approvalId: map['approvalId']?.toString() ?? '',
      orderId: map['orderId']?.toString() ?? '',
      targetType: map['targetType']?.toString() ?? '',
      targetId: map['targetId']?.toString() ?? '',
      approvalType: map['approvalType']?.toString() ?? '',
      approvalStatus: map['approvalStatus']?.toString() ?? '',
      approvedBy: map['approvedBy']?.toString() ?? '',
      comment: map['comment']?.toString() ?? '',
      approvedAt: DateTime.parse(map['approvedAt'].toString()),
    );
  }
}

// 참고: 디자인 시안 승인과 완성품 승인은 서로 다른 과정입니다.
// targetType과 targetId를 이용하여 승인 대상을 구분합니다.
// approvalType으로 승인 과정의 종류를 구분합니다.
// approvalStatus로 승인 또는 수정 요청 결과를 관리합니다.
