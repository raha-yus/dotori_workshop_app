
// 별도의 데이터베이스 없이 앱 실행 중 메모리에 데이터를 보관하는 구현 파일입니다.
// Repository에서 정의한 데이터 처리 기능을 실제 메모리 저장 방식으로 구현합니다.

import '../../models/order.dart';
import '../../models/message.dart';
import '../../models/proposal.dart';
import '../../models/attachment.dart';
import '../../models/approval.dart';

import '../add_memory.dart';
import 'order_repository.dart';
import 'conversation_repository.dart';

// 주문 및 소통 관련 데이터를 메모리에 저장하는 Repository 구현 클래스입니다.
class InMemoryRepository
    implements OrderRepository, ConversationRepository {

  // 주문 데이터 추가
  @override
  Future<void> addOrder(Order order) async {
    // 같은 주문 ID가 이미 존재하는지 확인합니다.
    if (AppMemory.getOrderById(order.orderId) != null) {
      throw Exception('이미 존재하는 주문 ID입니다.');
    }

    AppMemory.addOrder(order);
  }

  // 주문 ID를 이용한 주문 조회
  @override
  Future<Order?> getOrderById(String orderId) async {
    return AppMemory.getOrderById(orderId);
  }

  // 전체 주문 목록 조회
  @override
  Future<List<Order>> getOrders() async {
    return AppMemory.getOrders();
  }

  // 구매자 ID를 이용한 주문 목록 조회
  @override
  Future<List<Order>> getOrdersByBuyerId(String buyerId) async {
    return AppMemory.getOrdersByBuyerId(buyerId);
  }

  // 판매자 ID를 이용한 주문 목록 조회
  @override
  Future<List<Order>> getOrdersBySellerId(String sellerId) async {
    return AppMemory.getOrdersBySellerId(sellerId);
  }

  // 주문 상태 변경
  @override
  Future<bool> updateOrderStatus(
    String orderId,
    String status, {
    String changedBy = 'system',
    String description = '',
  }) async {
    return AppMemory.updateOrderStatus(
      orderId,
      status,
      changedBy: changedBy,
      description: description,
    );
  }

  // 메시지 데이터 추가
  @override
  Future<void> addMessage(Message message) async {
    // 연결된 주문이 존재하는지 확인합니다.
    if (AppMemory.getOrderById(message.orderId) == null) {
      throw Exception('메시지와 연결된 주문을 찾을 수 없습니다.');
    }

    AppMemory.addMessage(message);
  }

  // 주문 ID를 이용한 메시지 조회
  @override
  Future<List<Message>> getMessagesByOrderId(String orderId) async {
    return AppMemory.getMessagesByOrderId(orderId);
  }

  // 메시지 데이터 수정
  @override
  Future<bool> updateMessage(
    String messageId,
    Message message,
  ) async {
    if (message.messageId != messageId) {
      throw Exception('수정할 메시지 ID가 일치하지 않습니다.');
    }

    return AppMemory.updateMessage(messageId, message);
  }

  // 첨부 자료 데이터 추가
  @override
  Future<void> addAttachment(Attachment attachment) async {
    if (AppMemory.getOrderById(attachment.orderId) == null) {
      throw Exception('첨부 자료와 연결된 주문을 찾을 수 없습니다.');
    }

    AppMemory.addAttachment(attachment);
  }

  // 주문 ID를 이용한 첨부 자료 조회
  @override
  Future<List<Attachment>> getAttachmentsByOrderId(
    String orderId,
  ) async {
    return AppMemory.getAttachmentsByOrderId(orderId);
  }

  // 디자인 시안 데이터 추가
  @override
  Future<void> addProposal(Proposal proposal) async {
    if (AppMemory.getOrderById(proposal.orderId) == null) {
      throw Exception('시안과 연결된 주문을 찾을 수 없습니다.');
    }

    AppMemory.addProposal(proposal);
  }

  // 주문 ID를 이용한 디자인 시안 조회
  @override
  Future<List<Proposal>> getProposalsByOrderId(
    String orderId,
  ) async {
    return AppMemory.getProposalsByOrderId(orderId);
  }

  // 승인 및 수정 요청 기록 추가
  @override
  Future<void> addApproval(Approval approval) async {
    if (AppMemory.getOrderById(approval.orderId) == null) {
      throw Exception('승인 기록과 연결된 주문을 찾을 수 없습니다.');
    }

    AppMemory.addApproval(approval);
  }

  // 주문 ID를 이용한 승인 기록 조회
  @override
  Future<List<Approval>> getApprovalsByOrderId(
    String orderId,
  ) async {
    return AppMemory.getApprovalsByOrderId(orderId);
  }
}

// 참고: 모든 데이터는 AppMemory의 공통 저장 공간을 사용합니다.
// 따라서 구매자와 판매자는 동일한 주문 및 소통 데이터를 확인할 수 있습니다.
// 앱 종료 또는 브라우저 새로고침 시 데이터가 초기화됩니다.
// 실제 파일을 서버에 업로드하지 않고 샘플 자료 정보만 관리합니다.
