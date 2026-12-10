
// 상품 정보를 관리하는 데이터 모델 파일입니다.
// 도토리 공방에서 판매하는 상품의 기본 정보를 정의합니다.

class Product {
  // 상품 ID
  final String productId;

  // 상품명
  final String productName;

  // 상품 설명
  final String description;

  // 상품 가격
  final int price;

  // 상품 이미지 경로 (앱 내부 assets 경로)
  final String imagePath;

  // 선택 가능한 상품 옵션 목록
  final List<String> options;

  // 상품 데이터를 생성하는 생성자
  Product({
    required this.productId,
    required this.productName,
    required this.description,
    required this.price,
    required this.imagePath,
    this.options = const [],
  });

  // 상품 데이터를 Map 형태로 변환합니다.
  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'description': description,
      'price': price,
      'imagePath': imagePath,
      'options': options,
    };
  }

  // Map 데이터를 Product 객체로 변환합니다.
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      productId: map['productId']?.toString() ?? '',
      productName: map['productName']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      price: (map['price'] as num?)?.toInt() ?? 0,
      imagePath: map['imagePath']?.toString() ?? '',
      options: List<String>.from(map['options'] ?? []),
    );
  }
}

// 참고: 이 파일은 상품 자체의 정보를 관리합니다.
// 구매자가 선택한 옵션과 주문 상태는 order.dart에서 관리합니다.
// imagePath는 Firebase Storage 주소가 아닌 앱 내부 이미지 경로입니다.
