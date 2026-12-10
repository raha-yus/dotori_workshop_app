// 상품 정보를 관리하는 데이터 모델 파일입니다.
// 도토리 공방에서 판매하는 상품의 기본 정보를 정의합니다.

class Product {
  // 상품명
  final String productName;

  // 상품 설명
  final String description;

  // 상품 가격
  final int price;

  // 상품 이미지 경로
  final String imagePath;

  // 선택 가능한 상품 옵션 목록
  final List<String> options;

  // 상품 데이터를 생성하는 생성자
  Product({
    required this.productName,
    required this.description,
    required this.price,
    required this.imagePath,
    this.options = const [],
  });
}

// 참고: 이 파일은 상품 자체의 정보를 관리합니다.
// 실제 구매자가 선택한 상품과 주문 상태 등의 정보는 order.dart에서 관리합니다.