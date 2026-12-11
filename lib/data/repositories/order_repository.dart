
// 주문 데이터의 생성, 조회 및 변경을 관리하는 Repository 파일입니다.
// 화면에서 직접 저장 방식에 접근하지 않고 정해진 기능을 통해 주문 데이터를 처리하도록 합니다.

import '../../models/order.dart';
import '../../models/production_issue.dart';
import '../../models/status_history.dart';

// 주문 데이터 처리 기능을 정의하는 추상 클래스입니다.
abstract class OrderRepository {
  // 주문 생성 기능
  Future<void> addOrder(Order order);

  // 주문 ID를 이용한 주문 조회 기능
  Future<Order?> getOrderById(String orderId);

  // 전체 주문 목록 조회 기능
  Future<List<Order>> getOrders();

  // 구매자 ID를 이용한 주문 목록 조회 기능
  Future<List<Order>> getOrdersByBuyerId(String buyerId);

  // 판매자 ID를 이용한 주문 목록 조회 기능
  Future<List<Order>> getOrdersBySellerId(String sellerId);

  // 주문 상태 변경 기능
  Future<bool> updateOrderStatus(
    String orderId,
    String status, {
    String changedBy,
    String description,
  });

  // 주문별 상태 변경 이력 및 제작 불가 안내를 관리합니다.
  Future<void> addStatusHistory(StatusHistory history);
  Future<List<StatusHistory>> getStatusHistoriesByOrderId(String orderId);
  Future<void> addProductionIssue(ProductionIssue issue);
  Future<ProductionIssue?> getProductionIssueByOrderId(String orderId);
}

// 참고: 실제 데이터 저장 방식은 InMemory 구현에서 처리합니다.
// 이후 Firebase를 연결할 때도 이 기능을 기준으로 구현할 수 있습니다.
// 화면에서는 구체적인 저장 방식에 직접 의존하지 않도록 합니다.
