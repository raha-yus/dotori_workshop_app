
// 주문별 소통방과 관련된 데이터를 관리하는 Repository 파일입니다.
// 구매자와 판매자가 주고받는 메시지 및 소통 관련 자료를 처리합니다.

import '../../models/message.dart';
import '../../models/proposal.dart';
import '../../models/attachment.dart';
import '../../models/approval.dart';

// 주문별 소통 데이터 처리 기능을 정의하는 추상 클래스입니다.
abstract class ConversationRepository {
  // 메시지 추가 기능
  Future<void> addMessage(Message message);

  // 주문 ID를 이용한 메시지 조회 기능
  Future<List<Message>> getMessagesByOrderId(String orderId);

  // 메시지 수정 기능
  Future<bool> updateMessage(String messageId, Message message);

  // 첨부 자료 등록 기능
  Future<void> addAttachment(Attachment attachment);

  // 주문 ID를 이용한 첨부 자료 조회 기능
  Future<List<Attachment>> getAttachmentsByOrderId(String orderId);

  // 디자인 시안 등록 기능
  Future<void> addProposal(Proposal proposal);

  // 주문 ID를 이용한 디자인 시안 조회 기능
  Future<List<Proposal>> getProposalsByOrderId(String orderId);

  // 승인 및 수정 요청 기록 추가 기능
  Future<void> addApproval(Approval approval);

  // 주문 ID를 이용한 승인 기록 조회 기능
  Future<List<Approval>> getApprovalsByOrderId(String orderId);
}

// 참고: 주문별로 메시지와 자료를 구분하여 관리해야 합니다.
// 실제 데이터 저장은 InMemory 구현과 연결합니다.
// 시안 승인 여부는 Proposal을 직접 수정하지 않고 Approval 기록으로 관리합니다.
// 실제 파일 업로드 없이 앱 내부 샘플 자료의 정보만 저장합니다.
