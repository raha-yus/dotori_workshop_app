import '../models/order.dart';
import '../models/message.dart';
import '../models/proposal.dart';
import '../models/attachment.dart';
import '../models/approval.dart';
import '../models/status_history.dart';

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

  // 주문 데이터 추가
  static void addOrder(Order order) {
    orders.add(order);
  }

  // 전체 주문 데이터 조회
  static List<Order> getOrders() {
    return orders;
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

  // 주문 상태 수정 및 변경 이력 저장
  static void updateOrderStatus(
    String orderId,
    String status, {
    String changedBy = 'system',
  }) {
    for (final order in orders) {
      if (order.orderId == orderId) {
        // 기존 상태와 변경할 상태가 같은 경우 기록하지 않습니다.
        if (order.status == status) {
          return;
        }

        // 변경 전 상태 저장
        final previousStatus = order.status;

        // 주문 상태 변경
        order.status = status;

        // 상태 변경 이력 추가
        addStatusHistory(
          StatusHistory(
            historyId: DateTime.now().microsecondsSinceEpoch.toString(),
            orderId: orderId,
            previousStatus: previousStatus,
            newStatus: status,
            changedBy: changedBy,
            changedAt: DateTime.now(),
          ),
        );

        break;
      }
    }
  }

  // 메시지 데이터 추가
  static void addMessage(Message message) {
    messages.add(message);
  }

  // 전체 메시지 데이터 조회
  static List<Message> getMessages() {
    return messages;
  }

  // 메시지 데이터 수정
  static void updateMessage(int index, Message message) {
    if (index >= 0 && index < messages.length) {
      messages[index] = message;
    }
  }

  // 디자인 제안 데이터 추가
  static void addProposal(Proposal proposal) {
    proposals.add(proposal);
  }

  // 전체 디자인 제안 데이터 조회
  static List<Proposal> getProposals() {
    return proposals;
  }

  // 디자인 제안 승인 상태 수정
  static void updateProposalApproval(int index, bool isApproved) {
    if (index >= 0 && index < proposals.length) {
      proposals[index].isApproved = isApproved;
    }
  }

  // 첨부 자료 데이터 추가
  static void addAttachment(Attachment attachment) {
    attachments.add(attachment);
  }

  // 전체 첨부 자료 데이터 조회
  static List<Attachment> getAttachments() {
    return attachments;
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
    return approvals;
  }

  // 주문 ID를 이용한 승인 기록 조회
  static List<Approval> getApprovalsByOrderId(String orderId) {
    return approvals
        .where((approval) => approval.orderId == orderId)
        .toList();
  }

  // 주문 상태 변경 이력 추가
  static void addStatusHistory(StatusHistory history) {
    statusHistories.add(history);
  }

  // 전체 주문 상태 변경 이력 조회
  static List<StatusHistory> getStatusHistories() {
    return statusHistories;
  }

  // 주문 ID를 이용한 상태 변경 이력 조회
  static List<StatusHistory> getStatusHistoriesByOrderId(String orderId) {
    return statusHistories
        .where((history) => history.orderId == orderId)
        .toList();
  }
}