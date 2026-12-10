
 // 소통방에서 사용하는 메시지 데이터 모델 파일입니다.
 // 구매자와 판매자가 주고받는 메시지 정보를 관리합니다.

class Message {
  // 메시지 ID
  final String messageId;

  // 메시지가 연결된 주문 ID
  final String orderId;

  // 메시지 내용
  final String content;

  // 메시지 작성자 ID
  final String senderId;

  // 메시지 작성자 이름
  final String senderName;

  // 메시지 작성 시간
  final DateTime sentAt;

  // 메시지 데이터를 생성하는 생성자
  Message({
    required this.messageId,
    required this.orderId,
    required this.content,
    required this.senderId,
    required this.senderName,
    required this.sentAt,
  });

  // 메시지 데이터를 Map 형태로 변환합니다.
  Map<String, dynamic> toMap() {
    return {
      'messageId': messageId,
      'orderId': orderId,
      'content': content,
      'senderId': senderId,
      'senderName': senderName,
      'sentAt': sentAt.toIso8601String(),
    };
  }

  // Map 데이터를 Message 객체로 변환합니다.
  factory Message.fromMap(Map<String, dynamic> map) {
    return Message(
      messageId: map['messageId']?.toString() ?? '',
      orderId: map['orderId']?.toString() ?? '',
      content: map['content']?.toString() ?? '',
      senderId: map['senderId']?.toString() ?? '',
      senderName: map['senderName']?.toString() ?? '',
      sentAt: DateTime.parse(map['sentAt'].toString()),
    );
  }
}

// 참고: 메시지는 반드시 특정 주문과 연결하여 관리합니다.
// senderId를 통해 메시지를 작성한 사용자를 구분합니다.
// Firestore의 실시간 구독 기능을 이용하면 상대방의 메시지를 확인할 수 있습니다.
