
 // 주문 과정에서 사용하는 파일 및 첨부 자료 정보를 관리하는 데이터 모델 파일입니다.
 // 구매자가 제출한 원본 자료와 판매자가 등록한 자료 등을 구분합니다.

class Attachment {
  // 첨부 자료 ID
  final String attachmentId;

  // 첨부 자료가 연결된 주문 ID
  final String orderId;

  // 파일명
  final String fileName;

  // 자료 설명
  final String description;

  // 앱 내부 샘플 자료 경로
  final String samplePath;

  // 자료 유형 (원본 자료, 디자인 시안, 완성품 등)
  final String type;

  // 자료를 등록한 사용자 ID
  final String uploaderId;

  // 자료 등록 시간
  final DateTime uploadedAt;

  // 첨부 자료 버전
  final int version;

  // 시안 자료일 때 연결된 Proposal ID
  final String? relatedProposalId;

  // 첨부 자료 데이터를 생성하는 생성자
  Attachment({
    required this.attachmentId,
    required this.orderId,
    required this.fileName,
    this.description = '',
    required this.samplePath,
    required this.type,
    required this.uploaderId,
    required this.uploadedAt,
    this.version = 1,
    this.relatedProposalId,
  });

  // 첨부 자료 데이터를 Map 형태로 변환합니다.
  Map<String, dynamic> toMap() {
    return {
      'attachmentId': attachmentId,
      'orderId': orderId,
      'fileName': fileName,
      'description': description,
      'samplePath': samplePath,
      'type': type,
      'uploaderId': uploaderId,
      'uploadedAt': uploadedAt.toIso8601String(),
      'version': version,
      'relatedProposalId': relatedProposalId,
    };
  }

  // Map 데이터를 Attachment 객체로 변환합니다.
  factory Attachment.fromMap(Map<String, dynamic> map) {
    return Attachment(
      attachmentId: map['attachmentId']?.toString() ?? '',
      orderId: map['orderId']?.toString() ?? '',
      fileName: map['fileName']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      samplePath: map['samplePath']?.toString() ?? '',
      type: map['type']?.toString() ?? '',
      uploaderId: map['uploaderId']?.toString() ?? '',
      uploadedAt: DateTime.parse(map['uploadedAt'].toString()),
      version: int.tryParse(map['version']?.toString() ?? '') ?? 1,
      relatedProposalId: map['relatedProposalId']?.toString(),
    );
  }
}

// 참고: 실제 파일을 서버로 전송하거나 다운로드하지 않습니다.
// 앱에 포함된 샘플 자료의 경로와 설명만 관리합니다.
// samplePath는 앱 내부 assets 경로를 의미합니다.
