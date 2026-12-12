
import 'product.dart';

// 주문 정보를 관리하는 데이터 모델 파일입니다.
// 상품 정보, 주문자, 판매자, 주문 상태 등 주문에 필요한 정보를 저장합니다.

class Order {
  // 주문 번호
  final String orderId;

  // 주문한 상품 정보
  final Product product;

  // 구매자 ID
  final String buyerId;

  // 구매자 이름
  final String buyerName;

  // 판매자 ID
  final String sellerId;

  // 판매자 이름
  final String sellerName;

  // 구매자가 선택한 상품 옵션
  final List<String> selectedOptions;

  // 주문 당시 상품 가격
  final int productPrice;

  // 최종 주문 금액
  final int totalPrice;

  // 주문 요청 사항
  final String requestMessage;

  // 주문별 배송 정보. 기존 주문 데이터와 호환되도록 선택 항목으로 둡니다.
  final String recipientName;
  final String recipientPhone;
  final String shippingAddress;
  final String shippingAddressDetail;
  final String deliveryRequest;

  // 주문 상태
  final String status;

  // 주문 날짜
  final DateTime orderDate;

  // 주문 데이터를 생성하는 생성자
  Order({
    required this.orderId,
    required this.product,
    required this.buyerId,
    required this.buyerName,
    required this.sellerId,
    required this.sellerName,
    this.selectedOptions = const [],
    required this.productPrice,
    required this.totalPrice,
    this.requestMessage = '',
    this.recipientName = '',
    this.recipientPhone = '',
    this.shippingAddress = '',
    this.shippingAddressDetail = '',
    this.deliveryRequest = '',
    required this.status,
    required this.orderDate,
  });

  // 기존 주문 정보를 유지하면서 필요한 항목만 변경한 새 객체를 생성합니다.
  Order copyWith({
    String? status,
  }) {
    return Order(
      orderId: orderId,
      product: product,
      buyerId: buyerId,
      buyerName: buyerName,
      sellerId: sellerId,
      sellerName: sellerName,
      selectedOptions: selectedOptions,
      productPrice: productPrice,
      totalPrice: totalPrice,
      requestMessage: requestMessage,
      recipientName: recipientName,
      recipientPhone: recipientPhone,
      shippingAddress: shippingAddress,
      shippingAddressDetail: shippingAddressDetail,
      deliveryRequest: deliveryRequest,
      status: status ?? this.status,
      orderDate: orderDate,
    );
  }

  // 주문 데이터를 Map 형태로 변환합니다.
  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'product': product.toMap(),
      'buyerId': buyerId,
      'buyerName': buyerName,
      'sellerId': sellerId,
      'sellerName': sellerName,
      'selectedOptions': selectedOptions,
      'productPrice': productPrice,
      'totalPrice': totalPrice,
      'requestMessage': requestMessage,
      'recipientName': recipientName,
      'recipientPhone': recipientPhone,
      'shippingAddress': shippingAddress,
      'shippingAddressDetail': shippingAddressDetail,
      'deliveryRequest': deliveryRequest,
      'status': status,
      'orderDate': orderDate.toIso8601String(),
    };
  }

  // Map 데이터를 Order 객체로 변환합니다.
  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      orderId: map['orderId']?.toString() ?? '',
      product: Product.fromMap(
        Map<String, dynamic>.from(map['product'] ?? {}),
      ),
      buyerId: map['buyerId']?.toString() ?? '',
      buyerName: map['buyerName']?.toString() ?? '',
      sellerId: map['sellerId']?.toString() ?? '',
      sellerName: map['sellerName']?.toString() ?? '',
      selectedOptions: List<String>.from(
        map['selectedOptions'] ?? [],
      ),
      productPrice: (map['productPrice'] as num?)?.toInt() ?? 0,
      totalPrice: (map['totalPrice'] as num?)?.toInt() ?? 0,
      requestMessage: map['requestMessage']?.toString() ?? '',
      recipientName: map['recipientName']?.toString() ?? '',
      recipientPhone: map['recipientPhone']?.toString() ?? '',
      shippingAddress: map['shippingAddress']?.toString() ?? '',
      shippingAddressDetail: map['shippingAddressDetail']?.toString() ?? '',
      deliveryRequest: map['deliveryRequest']?.toString() ?? '',
      status: map['status']?.toString() ?? '주문 접수',
      orderDate: DateTime.parse(map['orderDate'].toString()),
    );
  }
}

// 참고: 주문 당시의 상품 가격과 선택 옵션을 별도로 저장합니다.
// 이후 상품 정보가 변경되어도 기존 주문 내용은 유지됩니다.
// 주문과 관련된 메시지, 시안, 승인, 첨부 자료 및 상태 이력은 orderId로 연결합니다.
// 주문 상태 변경 시 copyWith()를 사용하여 새로운 Order 객체를 생성합니다.
