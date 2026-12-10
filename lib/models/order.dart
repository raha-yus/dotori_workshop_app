import 'product.dart';

// 주문 정보를 관리하는 데이터 모델 파일입니다.
// 상품명, 주문자, 주문 상태 등 주문에 필요한 정보를 저장하는 구조를 정의합니다.

class Order {
  // 주문 번호
  final String orderId;

  // 주문한 상품 정보
  final Product product;

  // 주문자 이름
  final String buyerName;

  // 주문 상태
  String status;

  // 주문 날짜
  final DateTime orderDate;

  // 주문 데이터를 생성하는 생성자
  Order({
    required this.orderId,
    required this.product,
    required this.buyerName,
    required this.status,
    required this.orderDate,
  });
}