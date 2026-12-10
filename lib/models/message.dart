// 소통방에서 사용하는 메시지 데이터 모델 파일입니다.
// 구매자와 판매자가 주고받는 메시지 정보를 관리합니다.

class Message {
  // 메시지 내용
  final String content;

  // 메시지 작성자
  final String sender;

  // 메시지 작성 시간
  final DateTime sentAt;

  // 메시지 데이터를 생성하는 생성자
  Message({
    required this.content,
    required this.sender,
    required this.sentAt,
  });
}