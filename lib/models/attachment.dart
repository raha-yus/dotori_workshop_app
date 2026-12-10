// 주문 과정에서 사용하는 파일 및 첨부 자료 정보를 관리하는 데이터 모델 파일입니다.
// 구매자가 제출한 원본 자료와 판매자가 등록한 디자인 시안 및 완성품 자료 등을 구분합니다.

class Attachment {
  // 첨부 자료 ID
  final String attachmentId;

  // 첨부 자료가 연결된 주문 ID
  final String orderId;

  // 파일명
  final String fileName;

  // 파일 경로
  final String filePath;

  // 자료 유형
  final String type;

  // 자료를 등록한 사용자
  final String uploader;

  // 자료 등록 시간
  final DateTime uploadedAt;

  // 첨부 자료 데이터를 생성하는 생성자
  Attachment({
    required this.attachmentId,
    required this.orderId,
    required this.fileName,
    required this.filePath,
    required this.type,
    required this.uploader,
    required this.uploadedAt,
  });
}

// 참고: 실제 파일을 서버로 전송하는 기능은 구현하지 않습니다.
// 앱에 포함된 샘플 자료를 선택하고 등록하는 모의 기능으로 구현합니다.