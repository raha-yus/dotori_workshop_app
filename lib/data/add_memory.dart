
import '../models/order.dart';
import '../models/message.dart';
import '../models/proposal.dart';
import '../models/attachment.dart';
import '../models/approval.dart';
import '../models/status_history.dart';
import '../models/production_issue.dart';

// 앱 전체에서 공유하는 임시 데이터를 관리하는 파일입니다.
// 구매자와 판매자 화면에서 동일한 주문 및 소통 데이터를 사용할 수 있도록 합니다.

class AppMemory {
  // 주문 데이터 저장 공간
  static final List<Order> orders = [];

  // 메시지 데이터 저장 공간
  static final List<Message> messages = [];

  // 디자인 제안 데이터 저장 공간
  static final List<Proposal> proposals = [];

  // 첨부 자료 데이터 저장 공간
  static final List<Attachment> attachments = [];

  // 승인 기록 저장 공간
  static final List<Approval> approvals = [];

  // 주문 상태 변경 이력 저장 공간
  static final List<StatusHistory> statusHistories = [];

  // 제작 불가 안내는 주문별로 한 번 저장합니다.
  static final List<ProductionIssue> productionIssues = [];

  // 주문 데이터 추가
  static void addOrder(Order order) {
    orders.add(order);
  }

  // 전체 주문 데이터 조회
  static List<Order> getOrders() {
    return List.unmodifiable(orders);
  }

  // 주문 ID를 이용한 주문 조회
  static Order? getOrderById(String orderId) {
    for (final order in orders) {
      if (order.orderId == orderId) {
        return order;
      }
    }
    return null;
  }

  // 구매자 ID를 이용한 주문 조회
  static List<Order> getOrdersByBuyerId(String buyerId) {
    return orders
        .where((order) => order.buyerId == buyerId)
        .toList();
  }

  // 판매자 ID를 이용한 주문 조회
  static List<Order> getOrdersBySellerId(String sellerId) {
    return orders
        .where((order) => order.sellerId == sellerId)
        .toList();
  }

  // 주문 상태 수정 및 변경 이력 저장
  static bool updateOrderStatus(
    String orderId,
    String status, {
    String changedBy = 'system',
    String description = '',
  }) {
    final index = orders.indexWhere(
      (order) => order.orderId == orderId,
    );

    // 주문이 존재하지 않으면 변경하지 않습니다.
    if (index == -1) {
      return false;
    }

    final order = orders[index];

    // 기존 상태와 변경할 상태가 같은 경우 기록하지 않습니다.
    if (order.status == status) {
      return false;
    }

    // 변경 전 상태 저장
    final previousStatus = order.status;

    // copyWith()를 이용하여 새로운 주문 객체 생성
    orders[index] = order.copyWith(status: status);

    // 상태 변경 시간
    final changedAt = DateTime.now();

    // 상태 변경 이력 추가
    addStatusHistory(
      StatusHistory(
        historyId: changedAt.microsecondsSinceEpoch.toString(),
        orderId: orderId,
        previousStatus: previousStatus,
        newStatus: status,
        changedBy: changedBy,
        changedAt: changedAt,
        description: description,
      ),
    );

    return true;
  }

  // 메시지 데이터 추가
  static void addMessage(Message message) {
    if (messages.any((item) => item.messageId == message.messageId)) {
      throw Exception('이미 등록된 메시지 ID입니다.');
    }
    messages.add(message);
  }

  // 전체 메시지 데이터 조회
  static List<Message> getMessages() {
    return List.unmodifiable(messages);
  }

  // 주문 ID를 이용한 메시지 조회
  static List<Message> getMessagesByOrderId(String orderId) {
    return messages
        .where((message) => message.orderId == orderId)
        .toList();
  }

  // 메시지 데이터 수정
  static bool updateMessage(String messageId, Message message) {
    final index = messages.indexWhere(
      (item) => item.messageId == messageId,
    );

    if (index == -1) {
      return false;
    }

    messages[index] = message;
    return true;
  }

  // 디자인 제안 데이터 추가
  static void addProposal(Proposal proposal) {
    proposals.add(proposal);
  }

  // 전체 디자인 제안 데이터 조회
  static List<Proposal> getProposals() {
    return List.unmodifiable(proposals);
  }

  // 주문 ID를 이용한 디자인 제안 조회
  static List<Proposal> getProposalsByOrderId(String orderId) {
    return proposals
        .where((proposal) => proposal.orderId == orderId)
        .toList();
  }

  // 첨부 자료 데이터 추가
  static void addAttachment(Attachment attachment) {
    attachments.add(attachment);
  }

  // 전체 첨부 자료 데이터 조회
  static List<Attachment> getAttachments() {
    return List.unmodifiable(attachments);
  }

  // 주문 ID를 이용한 첨부 자료 조회
  static List<Attachment> getAttachmentsByOrderId(String orderId) {
    return attachments
        .where((attachment) => attachment.orderId == orderId)
        .toList();
  }

  // 승인 기록 추가
  static void addApproval(Approval approval) {
    approvals.add(approval);
  }

  // 전체 승인 기록 조회
  static List<Approval> getApprovals() {
    return List.unmodifiable(approvals);
  }

  // 주문 ID를 이용한 승인 기록 조회
  static List<Approval> getApprovalsByOrderId(String orderId) {
    return approvals
        .where((approval) => approval.orderId == orderId)
        .toList();
  }

  // 주문 상태 변경 이력 추가
  static void addStatusHistory(StatusHistory history) {
    if (statusHistories.any((item) => item.historyId == history.historyId)) return;
    statusHistories.add(history);
  }

  // 전체 주문 상태 변경 이력 조회
  static List<StatusHistory> getStatusHistories() {
    return List.unmodifiable(statusHistories);
  }

  // 주문 ID를 이용한 상태 변경 이력 조회
  static List<StatusHistory> getStatusHistoriesByOrderId(
    String orderId,
  ) {
    return statusHistories
        .where((history) => history.orderId == orderId)
        .toList();
  }

  static void addProductionIssue(ProductionIssue issue) {
    productionIssues.add(issue);
  }

  static List<ProductionIssue> getProductionIssues() =>
      List.unmodifiable(productionIssues);

  static ProductionIssue? getProductionIssueByOrderId(String orderId) {
    for (final issue in productionIssues) {
      if (issue.orderId == orderId) return issue;
    }
    return null;
  }

  // 모든 임시 데이터 초기화
  static void clearAll() {
    orders.clear();
    messages.clear();
    proposals.clear();
    attachments.clear();
    approvals.clear();
    statusHistories.clear();
    productionIssues.clear();
  }
}
