import 'dart:async';

import 'package:flutter/material.dart';

import '../../data/repositories/in_memory_repository.dart';
import '../../data/repositories/order_repository.dart';
import '../../data/repositories/conversation_repository.dart';
import '../../models/attachment.dart';
import '../../models/approval.dart';
import '../../models/message.dart';
import '../../models/order.dart';
import '../../models/proposal.dart';
import '../../models/production_issue.dart';
import '../../models/product.dart';
import '../../models/status_history.dart';

const ivory = Color(0xFFFBF9F3);
const brown = Color(0xFF432E20);
const olive = Color(0xFF70783E);
const line = Color(0xFFE2DACC);
const soft = Color(0xFFEFEFDF);

const _checkoutFieldLabels = <String>['받는 사람', '연락처', '주소', '상세 주소', '배송 요청사항'];

ThemeData dotoriTheme() => ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: ivory,
  colorScheme: ColorScheme.fromSeed(
    seedColor: olive,
    primary: olive,
    surface: ivory,
  ),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: brown, fontSize: 14, height: 1.6),
    titleLarge: TextStyle(
      color: brown,
      fontSize: 23,
      fontWeight: FontWeight.w700,
    ),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: ivory,
    foregroundColor: brown,
    centerTitle: false,
    elevation: 0,
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: line),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: line),
    ),
    contentPadding: const EdgeInsets.all(14),
  ),
);

// 시연 주문은 저장소 초기화에만 쓰고, 화면은 저장소의 주문을 조회합니다.
const List<Map<String, Object>> _previewOrderSeeds = [
  {
    'id': 'DT-001',
    'productId': 'STAMP-CUSTOM',
    'basePrice': 20000,
    'product': '그림 맞춤 도장',
    'total': 22000,
    'status': '자료 접수',
    'buyerRoute': 'E05',
    'sellerRoute': 'F02',
  },
  {
    'id': 'DT-002',
    'productId': 'STAMP-GENERAL',
    'basePrice': 15000,
    'product': '일반 도장',
    'total': 17000,
    'status': '제작 대기',
    'buyerRoute': 'E17',
    'sellerRoute': 'F06',
  },
  {
    'id': 'DT-003',
    'productId': 'STAMP-DIY',
    'basePrice': 30000,
    'product': '전체 DIY 맞춤 도장',
    'total': 32000,
    'status': '시안 확인 중',
    'buyerRoute': 'E06',
    'sellerRoute': 'F05',
  },
];

final List<Product> _productCatalog = _previewOrderSeeds
    .map(
      (row) => Product(
        productId: row['productId'] as String,
        productName: row['product'] as String,
        description: '',
        price: row['basePrice'] as int,
        imagePath: '',
      ),
    )
    .toList();

// 실제 앱에서는 숨기고 별도 UI 검토 앱에서만 표시합니다.
bool uiCatalogEnabled = false;

class PreviewState extends ChangeNotifier {
  PreviewState() {
    _orders = _previewOrderSeeds.map(_orderFromSeed).toList();
    _repositoryInitialization = _initializeOrderRepository();
  }

  final InMemoryRepository _memoryRepository = InMemoryRepository();
  OrderRepository get _orderRepository => _memoryRepository;
  ConversationRepository get _conversationRepository => _memoryRepository;
  late final Future<void> _repositoryInitialization;
  final Map<String, List<Message>> _messagesByOrder = {};
  final Map<String, List<Attachment>> _attachmentsByOrder = {};
  final Map<String, List<Proposal>> _proposalsByOrder = {};
  final Map<String, List<Approval>> _approvalsByOrder = {};
  final Set<String> _sendingMessageOrders = {};
  final Set<String> _registeringSourceOrders = {};
  final Set<String> _registeringProposalOrders = {};
  final Set<String> _mutatingProposalOrders = {};
  final Set<String> _mutatingFinishedOrders = {};
  final Map<String, List<StatusHistory>> _statusHistoriesByOrder = {};
  final Map<String, ProductionIssue?> _productionIssuesByOrder = {};
  List<Order> _orders = [];
  final Map<String, Map<String, Object>> _orderRoutes = {
    for (final row in _previewOrderSeeds) row['id'] as String: row,
  };

  Product productModel(String name) => _productCatalog.firstWhere(
    (item) => item.productName == name,
    orElse: () => _productCatalog[0],
  );

  Order _orderFromSeed(Map<String, Object> row) {
    final model = productModel(row['product'] as String);
    return Order(
      orderId: row['id'] as String,
      product: model,
      buyerId: 'buyer-demo',
      buyerName: '\uB3C4\uD1A0\uB9AC \uAD6C\uB9E4\uC790',
      sellerId: 'seller-demo',
      sellerName: '\uB3C4\uD1A0\uB9AC \uACF5\uBC29',
      productPrice: model.price,
      totalPrice: row['total'] as int,
      status: row['status'] as String,
      orderDate: DateTime(2026, 11, 25),
    );
  }

  Future<void> _initializeOrderRepository() async {
    for (final row in _previewOrderSeeds) {
      final order = _orderFromSeed(row);
      if (await _orderRepository.getOrderById(order.orderId) == null) {
        await _orderRepository.addOrder(order);
      }
    }
    _orders = await _orderRepository.getOrders();
    await _seedExistingDemoAttachment();
    for (final order in _orders) {
      await _loadOrderConversation(order.orderId);
    }
    _nextMockOrderNumber = _nextAvailableMockOrderNumber();
    notifyListeners();
  }

  // 기존 DT-001 시연 자료의 화면 표시와 시각을 Repository에 보존합니다.
  Future<void> _seedExistingDemoAttachment() async {
    const orderId = 'DT-001';
    const attachmentId = 'SRC-DT-001-v1';
    final attachments = await _conversationRepository.getAttachmentsByOrderId(
      orderId,
    );
    if (attachments.any((item) => item.attachmentId == attachmentId)) return;

    final flow = flowFor(orderId);
    final legacyTime = DateTime(2026, 11, 25, 14, 10);
    await _conversationRepository.addAttachment(
      Attachment(
        attachmentId: attachmentId,
        orderId: orderId,
        fileName: flow.sample,
        description: flow.description,
        samplePath: 'assets/samples/acorn.jpg',
        type: '원본 자료',
        uploaderId: 'buyer-demo',
        uploadedAt: legacyTime,
      ),
    );
    flow.registeredAt ??= legacyTime;
    flow.submitted = true;
  }

  Future<void> _loadOrderConversation(String orderId) async {
    final messages = await _conversationRepository.getMessagesByOrderId(
      orderId,
    );
    final attachments = await _conversationRepository.getAttachmentsByOrderId(
      orderId,
    );
    final proposals = await _conversationRepository.getProposalsByOrderId(
      orderId,
    );
    final approvals = await _conversationRepository.getApprovalsByOrderId(
      orderId,
    );
    final histories = await _orderRepository.getStatusHistoriesByOrderId(
      orderId,
    );
    final issue = await _orderRepository.getProductionIssueByOrderId(orderId);
    _messagesByOrder[orderId] = List<Message>.unmodifiable(messages);
    _attachmentsByOrder[orderId] = List<Attachment>.unmodifiable(attachments);
    _proposalsByOrder[orderId] = List<Proposal>.unmodifiable(proposals);
    _approvalsByOrder[orderId] = List<Approval>.unmodifiable(approvals);
    _statusHistoriesByOrder[orderId] = histories;
    _productionIssuesByOrder[orderId] = issue;
    _syncProposalFlow(orderId);
    _syncFinishedFlow(orderId);
    _syncProgress(orderId);
  }

  void _syncFinishedFlow(String orderId) {
    final items =
        (_attachmentsByOrder[orderId] ?? const <Attachment>[])
            .where((a) => a.type == '완성품')
            .toList()
          ..sort((a, b) => a.version.compareTo(b.version));
    if (items.isEmpty) return;
    final approvals = _approvalsByOrder[orderId] ?? const <Approval>[];
    final history = <Map<String, Object>>[];
    for (final item in items) {
      final related =
          approvals
              .where(
                (a) =>
                    a.targetType == 'attachment' &&
                    a.targetId == item.attachmentId &&
                    a.approvalType == 'finishedProduct',
              )
              .toList()
            ..sort((a, b) => a.approvedAt.compareTo(b.approvedAt));
      final approved = related.where((a) => a.approvalStatus == 'approved');
      final revision = related.where(
        (a) => a.approvalStatus == 'revisionRequested',
      );
      final snapshot = <String, Object>{
        'attachmentId': item.attachmentId,
        'version': item.version,
        'sample': item.fileName,
        'description': item.description,
        'samplePath': item.samplePath,
        'registeredAt': item.uploadedAt,
      };
      if (approved.isNotEmpty) {
        snapshot['approvedAt'] = approved.last.approvedAt;
        final order = _orders.where((o) => o.orderId == orderId);
        snapshot['approvedBy'] = order.isEmpty
            ? approved.last.approvedBy
            : order.first.buyerName;
      }
      if (revision.isNotEmpty) {
        snapshot['revisionNote'] = revision.last.comment;
        snapshot['revisionRequestedAt'] = revision.last.approvedAt;
      }
      history.add(snapshot);
    }
    final flow = flowFor(orderId);
    final latest = history.last;
    flow.finishedProductVersion = latest['version'] as int;
    flow.finishedProductUploaded = true;
    flow.finishedProductUploadedAt = latest['registeredAt'] as DateTime;
    flow.latestFinishedProduct = latest;
    flow.finishedProductHistory
      ..clear()
      ..addAll(history);
    flow.finishedProductApproved = latest['approvedAt'] != null;
    flow.finishedProductApprovedVersion = flow.finishedProductApproved
        ? latest['version'] as int
        : 0;
    flow.finishedProductApprovedAt = latest['approvedAt'] as DateTime?;
    flow.approvedFinishedProduct = flow.finishedProductApproved ? latest : null;
    flow.finishedProductRevisionRequested =
        latest['revisionRequestedAt'] != null && !flow.finishedProductApproved;
    flow.finishedProductRevisionNote = flow.finishedProductRevisionRequested
        ? latest['revisionNote'] as String? ?? ''
        : '';
  }

  void _syncProgress(String orderId) {
    final found = _orders.where((o) => o.orderId == orderId);
    if (found.isEmpty) return;
    final order = found.first;
    final flow = flowFor(orderId);
    final history = _statusHistoriesByOrder[orderId] ?? const <StatusHistory>[];
    final attachments = _attachmentsByOrder[orderId] ?? const <Attachment>[];
    if (attachments.any((a) => a.type == '원본 자료')) {
      flow.registered = true;
      flow.submitted = true;
    }
    flow.started =
        history.any((h) => h.newStatus == '시안 준비 중') ||
        (_proposalsByOrder[orderId]?.isNotEmpty ?? false);
    flow.generalProductionStarted =
        order.product.productName == '일반 도장' &&
        history.any(
          (h) => h.newStatus == '제작 중' && h.description == '일반 도장 제작을 시작했습니다.',
        );
    final shipped = history.where((h) => h.newStatus == '배송 중');
    final arrived = history.where((h) => h.newStatus == '주문 완료');
    flow.shipped = shipped.isNotEmpty || arrived.isNotEmpty;
    flow.shippedAt = shipped.isEmpty ? null : shipped.last.changedAt;
    flow.received = arrived.isNotEmpty;
    flow.receivedAt = arrived.isEmpty ? null : arrived.last.changedAt;
    flow.mockCanceled = order.status == '모의 취소';
    final cancels = history.where((h) => h.newStatus == '모의 취소');
    flow.mockCanceledAt = cancels.isEmpty ? null : cancels.last.changedAt;
    final issue = _productionIssuesByOrder[orderId];
    flow.productionBlockReason = issue?.reason ?? '';
    flow.alternativeProposal = issue?.alternative ?? '';
    flow.alternativeSentAt = issue?.createdAt;
    flow.productionRecords.clear();
    if (issue != null) {
      flow.productionRecords.add(
        PreviewOrderRecord(
          title: '대체 제작 안내',
          details: '제작이 어려운 부분: ${issue.reason}\n제안 대안: ${issue.alternative}',
          createdAt: issue.createdAt,
        ),
      );
    }
    if (cancels.isNotEmpty) {
      flow.productionRecords.add(
        PreviewOrderRecord(
          title: '협의 후 모의 주문 취소',
          details: cancels.last.description,
          createdAt: cancels.last.changedAt,
        ),
      );
    }
  }

  Map<String, Object> _proposalSnapshotForVersion(
    List<Proposal> proposals,
    List<Attachment> attachments,
    List<Approval> approvals,
    int version,
  ) {
    final versionProposals = proposals
        .where((item) => item.version == version)
        .toList();
    final latest = versionProposals.last;
    String sampleFor(String candidate, {bool secondary = false}) {
      final matches = versionProposals.where(
        (item) => item.candidate == candidate,
      );
      if (matches.isEmpty) return '';
      final suffix = secondary ? '-secondary' : '-main';
      for (final attachment in attachments) {
        if (attachment.relatedProposalId == matches.first.proposalId &&
            attachment.attachmentId.endsWith(suffix)) {
          return attachment.fileName;
        }
      }
      return '';
    }

    final snapshot = <String, Object>{
      'version': version,
      'candidateASample': sampleFor('A'),
      'candidateBSample': sampleFor('B'),
      'hasCandidateB': versionProposals.any(
        (item) => item.candidate == 'B' || item.hasCandidateB,
      ),
      'bodySample': sampleFor('DIY'),
      'stampSample': sampleFor('DIY', secondary: true),
      'description': latest.description,
      'registeredAt': latest.createdAt,
      'proposalIds': versionProposals.map((item) => item.proposalId).toList(),
    };
    final targetIds = versionProposals.map((item) => item.proposalId).toSet();
    final approval =
        approvals
            .where(
              (item) =>
                  item.targetType == 'proposal' &&
                  targetIds.contains(item.targetId) &&
                  item.approvalStatus == 'approved',
            )
            .toList()
          ..sort((a, b) => a.approvedAt.compareTo(b.approvedAt));
    if (approval.isNotEmpty) {
      final approved = approval.last;
      snapshot['approvedBy'] = '구매자';
      snapshot['approvedAt'] = approved.approvedAt;
      snapshot['approvedProposalId'] = approved.targetId;
    }
    final revisionRequests =
        approvals
            .where(
              (item) =>
                  item.targetType == 'proposal' &&
                  targetIds.contains(item.targetId) &&
                  item.approvalStatus == 'revisionRequested',
            )
            .toList()
          ..sort((a, b) => a.approvedAt.compareTo(b.approvedAt));
    if (revisionRequests.isNotEmpty) {
      snapshot['revisionNote'] = revisionRequests.last.comment;
      snapshot['revisionRequestedAt'] = revisionRequests.last.approvedAt;
    }
    return snapshot;
  }

  // Repository의 시안·승인 기록을 기존 화면용 PreviewOrderFlow에 투영합니다.
  void _syncProposalFlow(String orderId) {
    final proposals = _proposalsByOrder[orderId] ?? const <Proposal>[];
    if (proposals.isEmpty) return;
    final approvals = _approvalsByOrder[orderId] ?? const <Approval>[];
    final versions = proposals.map((item) => item.version).toSet().toList()
      ..sort();
    final latestVersion = versions.last;
    final latestProposals = proposals
        .where((item) => item.version == latestVersion)
        .toList();
    final latestIds = latestProposals.map((item) => item.proposalId).toSet();
    final latestRevision =
        approvals
            .where(
              (item) =>
                  item.targetType == 'proposal' &&
                  latestIds.contains(item.targetId) &&
                  item.approvalStatus == 'revisionRequested',
            )
            .toList()
          ..sort((a, b) => a.approvedAt.compareTo(b.approvedAt));
    final latestApproval =
        approvals
            .where(
              (item) =>
                  item.targetType == 'proposal' &&
                  latestIds.contains(item.targetId) &&
                  item.approvalStatus == 'approved',
            )
            .toList()
          ..sort((a, b) => a.approvedAt.compareTo(b.approvedAt));
    final history = versions
        .map(
          (version) => _proposalSnapshotForVersion(
            proposals,
            _attachmentsByOrder[orderId] ?? const <Attachment>[],
            approvals,
            version,
          ),
        )
        .toList();
    final flow = flowFor(orderId);
    final latestSnapshot = history.last;
    final approved = latestApproval.isEmpty
        ? null
        : latestProposals.firstWhere(
            (item) => item.proposalId == latestApproval.last.targetId,
          );

    flow.proposalVersion = latestVersion;
    flow.latestProposal = latestSnapshot;
    flow.proposalHistory
      ..clear()
      ..addAll(history.map((item) => Map<String, Object>.from(item)));
    flow.proposalRegisteredAt = latestProposals
        .map((item) => item.createdAt)
        .reduce((a, b) => a.isAfter(b) ? a : b);
    flow.revisionRequested = latestRevision.isNotEmpty;
    flow.revisionNote = latestRevision.isEmpty
        ? ''
        : latestRevision.last.comment;
    flow.proposalRegistered = latestRevision.isEmpty;
    flow.proposalApproved = approved != null;
    flow.approvedCandidate = approved?.candidate ?? '';
    flow.approvedVersion = approved?.version ?? 0;
    flow.approvedAt = latestApproval.isEmpty
        ? null
        : latestApproval.last.approvedAt;
    flow.approvedProposal = approved == null ? null : latestSnapshot;

    final selected = latestProposals.where(
      (item) => item.proposalId == flow.selectedProposalId,
    );
    if (selected.isEmpty || flow.selectedProposalVersion != latestVersion) {
      final preferredCandidate =
          latestProposals.any((item) => item.candidate == 'A')
          ? 'A'
          : latestProposals.first.candidate;
      final preferred = latestProposals.firstWhere(
        (item) => item.candidate == preferredCandidate,
      );
      flow.selectedCandidate = preferred.candidate;
      flow.selectedProposalId = preferred.proposalId;
      flow.selectedProposalVersion = latestVersion;
    }
  }

  List<Message> messagesForOrder(String orderId) =>
      _messagesByOrder[orderId] ?? const <Message>[];

  bool isCurrentUserMessage(Message message) {
    final order = _orders.where((item) => item.orderId == message.orderId);
    if (order.isEmpty) return false;
    return message.senderId ==
        (role == '판매자' ? order.first.sellerId : order.first.buyerId);
  }

  Future<bool> sendMessage(String content) async {
    final text = content.trim();
    if (text.isEmpty) return false;
    final orderId = selectedOrderId;
    final senderRole = role;
    if (!_sendingMessageOrders.add(orderId)) return false;
    try {
      final order = await _orderRepository.getOrderById(orderId);
      if (order == null) return false;
      final senderId = senderRole == '판매자' ? order.sellerId : order.buyerId;
      final senderName = senderRole == '판매자'
          ? order.sellerName
          : order.buyerName;
      final sentAt = DateTime.now();
      final message = Message(
        messageId: 'MSG-${sentAt.microsecondsSinceEpoch}',
        orderId: order.orderId,
        content: text,
        senderId: senderId,
        senderName: senderName,
        sentAt: sentAt,
      );
      await _conversationRepository.addMessage(message);
      await _loadOrderConversation(order.orderId);
      notifyListeners();
      return true;
    } finally {
      _sendingMessageOrders.remove(orderId);
    }
  }

  Future<bool> registerSelectedSource() async {
    final orderId = selectedOrderId;
    final registeringRole = role;
    if (registeringRole != '구매자' || !_registeringSourceOrders.add(orderId)) {
      return false;
    }
    try {
      final order = await _orderRepository.getOrderById(orderId);
      if (order == null) return false;
      final flow = flowFor(order.orderId);
      if (flow.registered || flow.sample.trim().isEmpty) return false;

      final registeredAt = DateTime.now();
      await _conversationRepository.addAttachment(
        Attachment(
          attachmentId: 'SRC-${order.orderId}-v1',
          orderId: order.orderId,
          fileName: flow.sample,
          description: flow.description.trim(),
          samplePath: 'assets/samples/acorn.jpg',
          type: '원본 자료',
          uploaderId: order.buyerId,
          uploadedAt: registeredAt,
        ),
      );
      flow.description = flow.description.trim();
      flow.registered = true;
      flow.submitted = true;
      flow.registeredAt = registeredAt;
      await _loadOrderConversation(order.orderId);
      await _syncOrderStatuses();
      notifyListeners();
      return true;
    } finally {
      _registeringSourceOrders.remove(orderId);
    }
  }

  List<Proposal> latestProposalsFor(String orderId) {
    final proposals = _proposalsByOrder[orderId] ?? const <Proposal>[];
    if (proposals.isEmpty) return const <Proposal>[];
    final version = proposals
        .map((item) => item.version)
        .reduce((a, b) => a > b ? a : b);
    return proposals.where((item) => item.version == version).toList();
  }

  bool _hasRevisionRequest(String orderId, String proposalId) =>
      (_approvalsByOrder[orderId] ?? const <Approval>[]).any(
        (item) =>
            item.targetType == 'proposal' &&
            item.targetId == proposalId &&
            item.approvalStatus == 'revisionRequested',
      );

  // 후보 선택은 최종 승인과 분리해 주문별 진행 상태에만 기록합니다.
  bool selectProposalCandidate(String candidate) {
    final flow = selectedFlow;
    if (role != '구매자' || flow.mockCanceled || flow.revisionRequested) {
      return false;
    }
    final matches = latestProposalsFor(selectedOrderId)
        .where((item) => item.candidate == candidate);
    if (matches.isEmpty) return false;
    final proposal = matches.first;
    if (_hasRevisionRequest(selectedOrderId, proposal.proposalId)) return false;
    flow.selectedCandidate = proposal.candidate;
    flow.selectedProposalId = proposal.proposalId;
    flow.selectedProposalVersion = proposal.version;
    notifyListeners();
    return true;
  }

  // 시안 후보와 연결 자료를 같은 주문·버전·등록 시각으로 저장합니다.
  Future<int?> registerProposal({
    required String candidateASample,
    required String candidateBSample,
    required bool hasCandidateB,
    required String bodySample,
    required String stampSample,
    required String description,
  }) async {
    final orderId = selectedOrderId;
    if (role != '판매자' || !_registeringProposalOrders.add(orderId)) {
      return null;
    }
    try {
      final order = await _orderRepository.getOrderById(orderId);
      final flow = flowFor(orderId);
      if (order == null ||
          flow.mockCanceled ||
          order.status == '모의 취소' ||
          !flow.started ||
          order.product.productName == '일반 도장') {
        return null;
      }
      final isDiy = order.product.productName == '전체 DIY 맞춤 도장';
      if (isDiy
          ? bodySample.trim().isEmpty || stampSample.trim().isEmpty
          : candidateASample.trim().isEmpty ||
                (hasCandidateB && candidateBSample.trim().isEmpty)) {
        return null;
      }
      final existing = _proposalsByOrder[orderId] ?? const <Proposal>[];
      final version = existing.isEmpty
          ? 1
          : existing
                    .map((item) => item.version)
                    .reduce((a, b) => a > b ? a : b) +
                1;
      final createdAt = DateTime.now();
      final records = <Proposal>[];
      if (isDiy) {
        records.add(
          Proposal(
            proposalId: 'PROP-$orderId-v$version-DIY',
            orderId: orderId,
            title: 'DIY 시안',
            description: description,
            candidate: 'DIY',
            version: version,
            sellerId: order.sellerId,
            createdAt: createdAt,
          ),
        );
      } else {
        if (candidateASample.trim().isNotEmpty) {
          records.add(
            Proposal(
              proposalId: 'PROP-$orderId-v$version-A',
              orderId: orderId,
              title: '시안 후보 A',
              description: description,
              candidate: 'A',
              hasCandidateB: hasCandidateB,
              version: version,
              sellerId: order.sellerId,
              createdAt: createdAt,
            ),
          );
        }
        if (hasCandidateB && candidateBSample.trim().isNotEmpty) {
          records.add(
            Proposal(
              proposalId: 'PROP-$orderId-v$version-B',
              orderId: orderId,
              title: '시안 후보 B',
              description: description,
              candidate: 'B',
              hasCandidateB: true,
              version: version,
              sellerId: order.sellerId,
              createdAt: createdAt,
            ),
          );
        }
      }
      if (records.isEmpty) return null;

      for (final proposal in records) {
        await _conversationRepository.addProposal(proposal);
        final samples = switch (proposal.candidate) {
          'A' => <(String, String)>[('main', candidateASample.trim())],
          'B' => <(String, String)>[('main', candidateBSample.trim())],
          _ => <(String, String)>[
            ('main', bodySample.trim()),
            ('secondary', stampSample.trim()),
          ],
        };
        for (final (part, sample) in samples) {
          await _conversationRepository.addAttachment(
            Attachment(
              attachmentId: 'ATT-${proposal.proposalId}-$part',
              orderId: orderId,
              fileName: sample,
              description: '',
              samplePath: 'assets/samples/acorn.jpg',
              type: '시안',
              uploaderId: order.sellerId,
              uploadedAt: createdAt,
              version: version,
              relatedProposalId: proposal.proposalId,
            ),
          );
        }
      }
      await _loadOrderConversation(orderId);
      await _syncOrderStatuses();
      notifyListeners();
      return version;
    } finally {
      _registeringProposalOrders.remove(orderId);
    }
  }

  // 수정 요청은 대상 Proposal ID에 연결한 Approval 기록으로 보존합니다.
  Future<bool> requestProposalRevision(String comment) async {
    final orderId = selectedOrderId;
    if (role != '구매자' ||
        comment.trim().isEmpty ||
        !_mutatingProposalOrders.add(orderId)) {
      return false;
    }
    try {
      final order = await _orderRepository.getOrderById(orderId);
      final flow = flowFor(orderId);
      final proposals = latestProposalsFor(orderId);
      final proposal = proposals.where(
        (item) => item.proposalId == flow.selectedProposalId,
      );
      if (order == null ||
          flow.mockCanceled ||
          order.status == '모의 취소' ||
          flow.proposalApproved ||
          order.product.productName == '일반 도장' ||
          flow.selectedProposalVersion != flow.proposalVersion ||
          proposal.isEmpty ||
          _hasRevisionRequest(orderId, flow.selectedProposalId!)) {
        return false;
      }
      final requestedAt = DateTime.now();
      await _conversationRepository.addApproval(
        Approval(
          approvalId: 'APR-${requestedAt.microsecondsSinceEpoch}',
          orderId: orderId,
          targetType: 'proposal',
          targetId: proposal.first.proposalId,
          approvalType: 'designProposal',
          approvalStatus: 'revisionRequested',
          approvedBy: order.buyerId,
          comment: comment.trim(),
          approvedAt: requestedAt,
        ),
      );
      await _loadOrderConversation(orderId);
      await _syncOrderStatuses();
      notifyListeners();
      return true;
    } finally {
      _mutatingProposalOrders.remove(orderId);
    }
  }

  // 유효한 최신 후보의 승인 기록 저장 후 주문을 제작 중으로 변경합니다.
  Future<bool> approveSelectedProposal() async {
    final orderId = selectedOrderId;
    if (role != '구매자' || !_mutatingProposalOrders.add(orderId)) {
      return false;
    }
    try {
      final order = await _orderRepository.getOrderById(orderId);
      final flow = flowFor(orderId);
      final proposals = latestProposalsFor(orderId);
      final proposal = proposals.where(
        (item) => item.proposalId == flow.selectedProposalId,
      );
      if (order == null ||
          flow.mockCanceled ||
          order.status == '모의 취소' ||
          flow.proposalApproved ||
          order.product.productName == '일반 도장' ||
          flow.revisionRequested ||
          flow.selectedProposalVersion != flow.proposalVersion ||
          proposal.isEmpty ||
          _hasRevisionRequest(orderId, flow.selectedProposalId!)) {
        return false;
      }
      final approvals = _approvalsByOrder[orderId] ?? const <Approval>[];
      if (approvals.any(
        (item) =>
            item.targetType == 'proposal' &&
            item.targetId == proposal.first.proposalId &&
            item.approvalStatus == 'approved',
      )) {
        return false;
      }

      final approvedAt = DateTime.now();
      await _conversationRepository.addApproval(
        Approval(
          approvalId: 'APR-${approvedAt.microsecondsSinceEpoch}',
          orderId: orderId,
          targetType: 'proposal',
          targetId: proposal.first.proposalId,
          approvalType: 'designProposal',
          approvalStatus: 'approved',
          approvedBy: order.buyerId,
          comment:
              '후보 ${proposal.first.candidate} · v${proposal.first.version}',
          approvedAt: approvedAt,
        ),
      );
      final statusUpdated = await _orderRepository.updateOrderStatus(
        orderId,
        '제작 중',
        changedBy: order.buyerId,
        description: '구매자가 최신 디자인 시안을 승인했습니다.',
      );
      if (!statusUpdated) {
        final currentOrder = await _orderRepository.getOrderById(orderId);
        if (currentOrder?.status != '제작 중') {
          throw StateError('시안 승인 후 주문 상태를 변경하지 못했습니다.');
        }
      }
      await _loadOrderConversation(orderId);
      _orders = await _orderRepository.getOrders();
      notifyListeners();
      return true;
    } finally {
      _mutatingProposalOrders.remove(orderId);
    }
  }

  Future<bool> startGeneralProduction(String orderId) async {
    if (selectedOrderId != orderId) return false;
    final order = await _orderRepository.getOrderById(orderId);
    final flow = flowFor(orderId);
    if (role != '판매자' ||
        order == null ||
        order.product.productName != '일반 도장' ||
        order.status == '모의 취소' ||
        flow.generalProductionStarted) {
      return false;
    }
    if (!await _orderRepository.updateOrderStatus(
      orderId,
      '제작 중',
      changedBy: order.sellerId,
      description: '일반 도장 제작을 시작했습니다.',
    )) {
      return false;
    }
    _orders = await _orderRepository.getOrders();
    await _loadOrderConversation(orderId);
    return true;
  }

  Future<int?> registerFinishedProduct(String orderId) async {
    if (role != '판매자' ||
        selectedOrderId != orderId ||
        !_mutatingFinishedOrders.add(orderId)) {
      return null;
    }
    try {
      final order = await _orderRepository.getOrderById(orderId);
      final flow = flowFor(orderId);
      final allowed = order?.product.productName == '일반 도장'
          ? flow.generalProductionStarted
          : flow.proposalApproved;
      final latest = flow.latestFinishedProduct;
      if (order == null ||
          order.status == '모의 취소' ||
          !allowed ||
          flow.finishedProductApproved ||
          flow.finishedProductSample.trim().isEmpty ||
          (flow.finishedProductUploaded &&
              !flow.finishedProductRevisionRequested &&
              latest?['sample'] == flow.finishedProductSample &&
              latest?['description'] ==
                  flow.finishedProductDescription.trim())) {
        return null;
      }
      final version = flow.finishedProductVersion + 1;
      final now = DateTime.now();
      await _conversationRepository.addAttachment(
        Attachment(
          attachmentId: 'FIN-$orderId-v$version',
          orderId: orderId,
          fileName: flow.finishedProductSample,
          description: flow.finishedProductDescription.trim(),
          samplePath: 'assets/samples/acorn.jpg',
          type: '완성품',
          uploaderId: order.sellerId,
          uploadedAt: now,
          version: version,
        ),
      );
      await _loadOrderConversation(orderId);
      await _syncOrderStatuses();
      return version;
    } finally {
      _mutatingFinishedOrders.remove(orderId);
    }
  }

  Future<bool> requestFinishedProductRevision(
    String orderId,
    String comment,
  ) async {
    if (role != '구매자' ||
        selectedOrderId != orderId ||
        comment.trim().isEmpty ||
        !_mutatingFinishedOrders.add(orderId)) {
      return false;
    }
    try {
      final order = await _orderRepository.getOrderById(orderId);
      final flow = flowFor(orderId);
      final id = flow.latestFinishedProduct?['attachmentId'] as String?;
      if (order == null ||
          order.status == '모의 취소' ||
          id == null ||
          flow.finishedProductApproved ||
          flow.finishedProductRevisionRequested) {
        return false;
      }
      final now = DateTime.now();
      await _conversationRepository.addApproval(
        Approval(
          approvalId: 'APR-FIN-REV-${now.microsecondsSinceEpoch}',
          orderId: orderId,
          targetType: 'attachment',
          targetId: id,
          approvalType: 'finishedProduct',
          approvalStatus: 'revisionRequested',
          approvedBy: order.buyerId,
          comment: comment.trim(),
          approvedAt: now,
        ),
      );
      await _loadOrderConversation(orderId);
      await _syncOrderStatuses();
      return true;
    } finally {
      _mutatingFinishedOrders.remove(orderId);
    }
  }

  Future<bool> approveFinishedProduct(String orderId, int version) async {
    if (role != '구매자' ||
        selectedOrderId != orderId ||
        !_mutatingFinishedOrders.add(orderId)) {
      return false;
    }
    try {
      final order = await _orderRepository.getOrderById(orderId);
      final flow = flowFor(orderId);
      final item = flow.latestFinishedProduct;
      final id = item?['attachmentId'] as String?;
      if (order == null ||
          order.status == '모의 취소' ||
          id == null ||
          version != flow.finishedProductVersion ||
          item?['version'] != version ||
          flow.finishedProductRevisionRequested ||
          flow.finishedProductApproved) {
        return false;
      }
      final now = DateTime.now();
      await _conversationRepository.addApproval(
        Approval(
          approvalId: 'APR-FIN-OK-${now.microsecondsSinceEpoch}',
          orderId: orderId,
          targetType: 'attachment',
          targetId: id,
          approvalType: 'finishedProduct',
          approvalStatus: 'approved',
          approvedBy: order.buyerId,
          comment: '완성품 v$version',
          approvedAt: now,
        ),
      );
      if (!await _orderRepository.updateOrderStatus(
        orderId,
        '발송 대기',
        changedBy: order.buyerId,
        description: '구매자가 최신 완성품을 확정했습니다.',
      )) {
        throw StateError('완성품 승인 상태를 저장하지 못했습니다.');
      }
      _orders = await _orderRepository.getOrders();
      await _loadOrderConversation(orderId);
      return true;
    } finally {
      _mutatingFinishedOrders.remove(orderId);
    }
  }

  Future<bool> changeDeliveryStatus(
    String orderId, {
    required bool arrival,
  }) async {
    if (selectedOrderId != orderId) return false;
    if (!_mutatingFinishedOrders.add(orderId)) return false;
    try {
      final order = await _orderRepository.getOrderById(orderId);
      final flow = flowFor(orderId);
      if (order == null || order.status == '모의 취소') return false;
      if (arrival
          ? role != '구매자' || order.status != '배송 중' || flow.received
          : role != '판매자' ||
                order.status != '발송 대기' ||
                !flow.finishedProductApproved ||
                flow.shipped) {
        return false;
      }
      if (!await _orderRepository.updateOrderStatus(
        orderId,
        arrival ? '주문 완료' : '배송 중',
        changedBy: arrival ? order.buyerId : order.sellerId,
        description: arrival ? '구매자가 상품 도착을 확인했습니다.' : '판매자가 주문 발송을 완료했습니다.',
      )) {
        return false;
      }
      _orders = await _orderRepository.getOrders();
      await _loadOrderConversation(orderId);
      return true;
    } finally {
      _mutatingFinishedOrders.remove(orderId);
    }
  }

  Future<bool> saveProductionIssue(String orderId) async {
    if (role != '판매자' ||
        selectedOrderId != orderId ||
        !_mutatingFinishedOrders.add(orderId)) {
      return false;
    }
    try {
      final order = await _orderRepository.getOrderById(orderId);
      final flow = flowFor(orderId);
      final reason = flow.productionBlockReasonDraft.trim();
      final alternative = flow.alternativeProposalDraft.trim();
      if (order == null ||
          order.status == '모의 취소' ||
          !canManageProductionIssue(orderId) ||
          reason.isEmpty ||
          alternative.isEmpty ||
          await _orderRepository.getProductionIssueByOrderId(orderId) != null) {
        return false;
      }
      final now = DateTime.now();
      await _orderRepository.addProductionIssue(
        ProductionIssue(
          issueId: 'ISSUE-$orderId-${now.microsecondsSinceEpoch}',
          orderId: orderId,
          reason: reason,
          alternative: alternative,
          sellerId: order.sellerId,
          createdAt: now,
        ),
      );
      await _loadOrderConversation(orderId);
      notifyListeners();
      return true;
    } finally {
      _mutatingFinishedOrders.remove(orderId);
    }
  }

  Future<bool> cancelMockOrder(String orderId) async {
    if (role != '판매자' ||
        selectedOrderId != orderId ||
        !_mutatingFinishedOrders.add(orderId)) {
      return false;
    }
    try {
      final order = await _orderRepository.getOrderById(orderId);
      final issue = await _orderRepository.getProductionIssueByOrderId(orderId);
      if (order == null ||
          order.status == '모의 취소' ||
          issue == null ||
          !canManageProductionIssue(orderId)) {
        return false;
      }
      if (!await _orderRepository.updateOrderStatus(
        orderId,
        '모의 취소',
        changedBy: order.sellerId,
        description:
            '제작 불가: ${issue.reason}\n대안 안내: ${issue.alternative}\n고객 협의 후 취소',
      )) {
        return false;
      }
      _orders = await _orderRepository.getOrders();
      await _loadOrderConversation(orderId);
      return true;
    } finally {
      _mutatingFinishedOrders.remove(orderId);
    }
  }

  int _nextAvailableMockOrderNumber() {
    var number = 1;
    while (_orders.any(
      (order) => order.orderId == 'MOCK-${number.toString().padLeft(3, '0')}',
    )) {
      number++;
    }
    return number;
  }

  Map<String, Object> _orderView(Order order) {
    final seed = _orderRoutes[order.orderId];
    final generalName = _previewOrderSeeds[1]['product'];
    final isGeneral = order.product.productName == generalName;
    return {
      'id': order.orderId,
      'product': order.product.productName,
      'total': order.totalPrice,
      'status': order.status,
      'recipientName': order.recipientName,
      'recipientPhone': order.recipientPhone,
      'shippingAddress': order.shippingAddress,
      'shippingAddressDetail': order.shippingAddressDetail,
      'deliveryRequest': order.deliveryRequest,
      'buyerRoute': seed?['buyerRoute'] ?? (isGeneral ? 'E17' : 'E01'),
      'sellerRoute': seed?['sellerRoute'] ?? (isGeneral ? 'F06' : 'F02'),
    };
  }

  String role = '구매자';
  String product = '그림 맞춤 도장';
  String buyerOrderFilter = '전체';
  String sellerOrderFilter = '전체';
  String? completedOrderId;

  // 주문 목록에서 선택한 주문 정보는 상품 구매 옵션과 별도로 관리합니다.
  String selectedOrderId = 'DT-001';
  String selectedOrderProduct = '그림 맞춤 도장';

  final Map<String, PreviewOrderFlow> orderFlows = {
    // 기존 시연용 주문의 초기 상태 및 샘플 정보
    'DT-001': PreviewOrderFlow(
      sample: '그림 샘플 01',
      description: '도토리 그림을 도장면에 넣어주세요.',
      registered: true,
    ),
    'DT-002': PreviewOrderFlow(),
    'DT-003': PreviewOrderFlow(),
  };

  String? pendingPreviewOrderId;
  // 구매자가 확정하려는 완성품의 주문 번호 및 버전
  String? pendingFinishedProductOrderId;
  int? pendingFinishedProductVersion;
  // 배송 확인 모달을 연 주문과 모달 화면을 임시로 보관합니다.
  String? pendingDeliveryOrderId;
  String? pendingDeliveryModalId;
  String? pendingMockCancelOrderId;
  String selectedFileCategory = '구매자 자료';
  String? selectedFileId;

  int _nextMockOrderNumber = 1;

  List<Map<String, Object>> get allOrders =>
      _orders.map(_orderView).toList(growable: false);

  String orderFilterFor(String screenId) =>
      screenId == 'F01' ? sellerOrderFilter : buyerOrderFilter;

  void setOrderFilter(String screenId, String value) {
    if (screenId == 'D01') {
      buyerOrderFilter = value;
    } else if (screenId == 'F01') {
      sellerOrderFilter = value;
    }
    // 필터는 화면 표시 상태만 바꾸고 주문 Repository에는 쓰지 않습니다.
    notifyListeners();
  }

  DateTime orderDateFor(String orderId) =>
      _orders.firstWhere((order) => order.orderId == orderId).orderDate;

  Map<String, Object> get selectedOrder => orderFor(selectedOrderId);

  // 선택 ID가 없을 때 다른 주문의 정보를 대신 반환하지 않습니다.
  Map<String, Object>? orderDataFor(String orderId) {
    final matches = _orders.where((order) => order.orderId == orderId);
    return matches.isEmpty ? null : _orderView(matches.first);
  }

  int get selectedOrderTotal => selectedOrder['total'] as int;

  PreviewOrderFlow get selectedFlow => flowFor(selectedOrderId);

  String get selectedOrderStatus {
    return statusForOrder(selectedOrderId);
  }

  bool canManageProductionIssue(String id) {
    if (!_orders.any((order) => order.orderId == id)) return false;
    final f = flowFor(id);
    return f.registered &&
        !f.mockCanceled &&
        !f.started &&
        !f.proposalRegistered &&
        !f.proposalApproved &&
        !f.generalProductionStarted &&
        !f.finishedProductUploaded &&
        !f.finishedProductApproved &&
        !f.shipped &&
        !f.received &&
        ['자료 접수', '자료 등록 대기', '제작 대기'].contains(orderFor(id)['status']);
  }

  // 주문별 진행 상황에 따라 현재 주문 상태를 반환합니다.
  String statusForOrder(String orderId) {
    final matches = _orders.where((order) => order.orderId == orderId);
    return matches.isEmpty ? '주문을 찾을 수 없음' : matches.first.status;
  }

  String _expectedStatusForOrder(String orderId) {
    final flow = flowFor(orderId);
    if (flow.mockCanceled) return '모의 취소';

    // 도착 확인이 완료된 주문은 다른 제작 상태보다 우선합니다.
    if (flow.received) return '주문 완료';

    // 판매자가 발송한 주문은 배송 중 상태로 표시합니다.
    if (flow.shipped) return '배송 중';

    // 구매자가 완성품을 확정한 상태
    if (flow.finishedProductApproved) {
      return '발송 대기';
    }

    // 구매자가 완성품 수정을 요청한 상태
    if (flow.finishedProductRevisionRequested) {
      return '완성품 수정 중';
    }

    // 판매자가 완성품을 등록한 상태
    if (flow.finishedProductUploaded) {
      return '완성품 확인 중';
    }

    // 일반 도장은 판매자가 제작을 시작한 뒤 제작 중으로 표시합니다.
    if (orderFor(orderId)['product'] == '일반 도장' &&
        flow.generalProductionStarted) {
      return '제작 중';
    }

    // 구매자가 시안을 확정한 상태
    if (flow.proposalApproved) return '제작 중';

    // 판매자가 시안을 등록한 상태
    if (flow.proposalRegistered) return '시안 확인 중';

    // 판매자가 시안 작업을 시작한 상태
    if (flow.started) return '시안 준비 중';

    // 구매자가 자료를 등록한 상태
    if (flow.registered) return '자료 접수';

    // 기존 주문의 초기 상태
    return orderFor(orderId)['status'] as String;
  }

  // 선택한 주문에 속한 원본 자료, 시안, 완성품의 등록 이력을 구성합니다.
  List<PreviewFileAsset> filesForOrder(String orderId) {
    final files = <PreviewFileAsset>[];

    for (final attachment in _attachmentsByOrder[orderId] ?? const []) {
      if (attachment.type != '원본 자료') continue;
      final matchingOrders = _orders.where((item) => item.orderId == orderId);
      files.add(
        PreviewFileAsset(
          id: attachment.attachmentId,
          orderId: attachment.orderId,
          family: 'source',
          category: '구매자 자료',
          title: '주문 원본 자료',
          sample: attachment.fileName,
          description: attachment.description,
          version: attachment.version,
          uploader:
              matchingOrders.isEmpty ||
                  attachment.uploaderId != matchingOrders.first.sellerId
              ? '구매자'
              : '판매자',
          createdAt: attachment.uploadedAt,
          samplePath: attachment.samplePath,
        ),
      );
    }

    final attachments = _attachmentsByOrder[orderId] ?? const <Attachment>[];
    final approvals = _approvalsByOrder[orderId] ?? const <Approval>[];
    final order = _orders.where((item) => item.orderId == orderId);
    for (final proposal in _proposalsByOrder[orderId] ?? const <Proposal>[]) {
      final linkedAttachments = attachments.where(
        (item) => item.relatedProposalId == proposal.proposalId,
      );
      Attachment? mainAttachment;
      Attachment? secondaryAttachment;
      for (final attachment in linkedAttachments) {
        if (attachment.attachmentId.endsWith('-main')) {
          mainAttachment = attachment;
        } else if (attachment.attachmentId.endsWith('-secondary')) {
          secondaryAttachment = attachment;
        }
      }
      final linkedApprovals =
          approvals
              .where(
                (item) =>
                    item.targetType == 'proposal' &&
                    item.targetId == proposal.proposalId &&
                    item.approvalStatus == 'approved',
              )
              .toList()
            ..sort((a, b) => a.approvedAt.compareTo(b.approvedAt));
      final revisionRequests =
          approvals
              .where(
                (item) =>
                    item.targetType == 'proposal' &&
                    item.targetId == proposal.proposalId &&
                    item.approvalStatus == 'revisionRequested',
              )
              .toList()
            ..sort((a, b) => a.approvedAt.compareTo(b.approvedAt));
      final approved = linkedApprovals.isEmpty ? null : linkedApprovals.last;
      files.add(
        PreviewFileAsset(
          id: proposal.proposalId,
          orderId: orderId,
          family: 'proposal-${proposal.candidate}',
          category: '시안',
          title: proposal.title,
          sample: mainAttachment?.fileName ?? '시안 ${proposal.candidate}',
          description: [
            if (proposal.candidate.isNotEmpty) '후보: ${proposal.candidate}',
            if (proposal.description.isNotEmpty) proposal.description,
            if (secondaryAttachment != null)
              '보조 자료: ${secondaryAttachment.fileName}',
            for (final request in revisionRequests)
              '수정 요청 (${_formatPreviewTime(request.approvedAt)}): ${request.comment}',
          ].join('\n'),
          version: proposal.version,
          uploader: '판매자',
          createdAt: proposal.createdAt,
          approvedBy: approved == null
              ? null
              : order.isEmpty
              ? approved.approvedBy
              : order.first.buyerName,
          approvedAt: approved?.approvedAt,
          samplePath: mainAttachment?.samplePath,
        ),
      );
    }

    for (final attachment in attachments.where((item) => item.type == '완성품')) {
      final approvalsForFile =
          approvals
              .where(
                (item) =>
                    item.targetType == 'attachment' &&
                    item.targetId == attachment.attachmentId &&
                    item.approvalType == 'finishedProduct' &&
                    item.approvalStatus == 'approved',
              )
              .toList()
            ..sort((a, b) => a.approvedAt.compareTo(b.approvedAt));
      final approved = approvalsForFile.isEmpty ? null : approvalsForFile.last;
      final version = attachment.version;
      files.add(
        PreviewFileAsset(
          id: attachment.attachmentId,
          orderId: orderId,
          family: 'finished',
          category: '완성품',
          title: '완성품',
          sample: attachment.fileName,
          description: attachment.description,
          version: version,
          uploader: '판매자',
          createdAt: attachment.uploadedAt,
          approvedBy: approved == null
              ? null
              : order.isEmpty
              ? approved.approvedBy
              : order.first.buyerName,
          approvedAt: approved?.approvedAt,
          samplePath: attachment.samplePath,
        ),
      );
    }
    return files;
  }

  PreviewFileAsset? get selectedFile {
    final files = filesForOrder(selectedOrderId);
    for (final file in files) {
      if (file.id == selectedFileId) return file;
    }
    return files.isEmpty ? null : files.last;
  }

  void selectFile(PreviewFileAsset file) {
    selectedFileId = file.id;
  }

  // 주문 진행 상황에 맞는 구매자 소통방을 반환합니다.
  String get selectedBuyerRoute {
    final productName = selectedOrderProduct;
    final flow = selectedFlow;
    if (flow.mockCanceled) return 'G07';

    if (flow.received) return 'E16';
    if (flow.shipped) return 'E14';

    // 완성품 확정 후 발송 대기 화면
    if (flow.finishedProductApproved) {
      return 'E13';
    }

    // 완성품 수정 요청 후 수정본 등록 대기 화면
    if (flow.finishedProductRevisionRequested) {
      return 'E11';
    }

    // 완성품 등록 후 구매자의 완성품 확인 화면
    if (flow.finishedProductUploaded) {
      return 'E11';
    }

    // 일반 도장은 시안 확인 과정이 필요하지 않습니다.
    if (productName == '일반 도장') return 'E17';

    // 시안 확정 후 제작 중 화면
    if (flow.proposalApproved) return 'E10';

    // 상품별 시안 선택 화면
    if (flow.proposalRegistered) {
      return productName == '전체 DIY 맞춤 도장' ? 'E06' : 'E05';
    }

    // 시안 준비 중 화면
    if (flow.started) return 'E04';

    // 자료 등록 결과 화면
    if (flow.submitted) return 'E03';

    // 기존 주문의 초기 화면
    return selectedOrder['buyerRoute'] as String;
  }

  // 주문 진행 상황에 맞는 판매자 소통방을 반환합니다.
  String get selectedSellerRoute {
    final productName = selectedOrderProduct;
    final flow = selectedFlow;
    if (flow.mockCanceled) return 'G07';

    if (flow.shipped) return 'F11';

    // 완성품 확정 후 배송 준비 화면
    if (flow.finishedProductApproved) {
      return 'F09';
    }

    // 완성품 수정 요청 후 수정본 작성 화면
    if (flow.finishedProductRevisionRequested) {
      return 'F07';
    }

    // 완성품을 등록한 판매자는 등록 완료 화면으로 이동합니다.
    if (flow.finishedProductUploaded) {
      return 'F08';
    }

    // 일반 도장은 제작 관리 화면으로 이동합니다.
    if (productName == '일반 도장') return 'F06';

    // 구매자가 시안을 확정한 상태
    if (flow.proposalApproved) return 'F06';

    // 구매자의 시안 확정을 기다리는 상태
    if (flow.proposalRegistered) return 'F05';

    // 상품별 시안 작성 화면
    if (flow.started) {
      return productName == '전체 DIY 맞춤 도장' ? 'F04' : 'F03';
    }

    // 구매자의 자료를 확인하는 화면
    if (flow.registered || selectedOrderId.startsWith('MOCK-')) {
      return 'F02';
    }

    // 기존 주문의 초기 화면
    return selectedOrder['sellerRoute'] as String;
  }

  // 취소 후 기존 대화는 읽을 수 있도록 주문 진행 직전의 화면을 반환합니다.
  String get canceledConversationRoute {
    if (role == '판매자') return 'F02';
    if (selectedOrderProduct == '일반 도장') return 'E17';
    return selectedFlow.submitted ? 'E03' : 'E01';
  }

  PreviewOrderFlow flowFor(String orderId) =>
      orderFlows.putIfAbsent(orderId, () => PreviewOrderFlow());

  Map<String, Object> orderFor(String orderId) => allOrders.firstWhere(
    (order) => order['id'] == orderId,
    orElse: () => _orderView(_orders.first),
  );

  // 상품별 옵션 선택 정보입니다.
  // 빈 문자열은 아직 선택하지 않은 상태를 의미합니다.
  String design = '';
  String ink = '';
  String diy = '';

  String candidate = 'A';
  String sample = '';
  String paymentResult = '성공';

  final Map<String, String> fields = {};
  int get base => productModel(product).price;

  int get total => base + (ink == '구매함 (+2,000원)' ? 2000 : 0) + 2000;

  // 새로운 상품의 옵션 선택을 시작합니다.
  void resetProductOptions(String productName) {
    update(() {
      product = productName;
      design = '';
      ink = '';
      diy = '';
      for (final label in _checkoutFieldLabels) {
        fields.remove(label);
      }
    });
  }

  // 상품별 필수 옵션 선택 여부를 확인합니다.
  bool get hasRequiredOptions {
    if (ink.isEmpty) return false;

    switch (product) {
      case '일반 도장':
        return design.isNotEmpty;

      case '그림 맞춤 도장':
        return true;

      case '전체 DIY 맞춤 도장':
        return diy.isNotEmpty;

      default:
        return false;
    }
  }

  // 주문 목록에서 선택한 주문 정보를 저장합니다.
  void selectOrder(String orderId) {
    final order = orderFor(orderId);

    update(() {
      selectedOrderId = orderId;
      selectedOrderProduct = order['product'] as String;
    });
    unawaited(_loadOrderConversation(orderId).then((_) => notifyListeners()));
  }

  // 구매자의 자료 선택을 시작합니다.
  void beginSampleSelection() {
    final flow = selectedFlow;
    flow.pendingSample = flow.sample;
    notifyListeners();
  }

  // 새로운 모의 주문 번호를 생성합니다.
  String startMockOrder() {
    completedOrderId = null;
    _nextMockOrderNumber = _nextAvailableMockOrderNumber();
    final id = 'MOCK-${_nextMockOrderNumber.toString().padLeft(3, '0')}';
    _nextMockOrderNumber++;
    pendingPreviewOrderId = id;
    return id;
  }

  // 모의 결제가 완료된 주문을 저장합니다.
  Future<void> finishMockOrder({required DateTime completedAt}) async {
    final id = pendingPreviewOrderId;
    if (id == null) return;
    await _repositoryInitialization;
    if (await _orderRepository.getOrderById(id) != null) {
      pendingPreviewOrderId = null;
      return;
    }
    final productName = product;
    final model = productModel(productName);
    final seed = _previewOrderSeeds.firstWhere(
      (row) => row['product'] == productName,
    );
    final order = Order(
      orderId: id,
      product: model,
      buyerId: 'buyer-demo',
      buyerName: '\uB3C4\uD1A0\uB9AC \uAD6C\uB9E4\uC790',
      sellerId: 'seller-demo',
      sellerName: '\uB3C4\uD1A0\uB9AC \uACF5\uBC29',
      selectedOptions: [
        if (design.isNotEmpty) design,
        if (diy.isNotEmpty) diy,
        if (ink.isNotEmpty) ink,
        '\uBC30\uC1A1\uBE44: 2,000\uC6D0',
      ],
      productPrice: model.price,
      totalPrice: total,
      // 입력 순서에 의존하지 않고 필드별 배송 정보를 주문에 보존합니다.
      requestMessage: fields['제작 요청사항'] ?? '',
      recipientName: fields['받는 사람'] ?? '',
      recipientPhone: fields['연락처'] ?? '',
      shippingAddress: fields['주소'] ?? '',
      shippingAddressDetail: fields['상세 주소'] ?? '',
      deliveryRequest: fields['배송 요청사항'] ?? '',
      status: productName == _previewOrderSeeds[1]['product']
          ? seed['status'] as String
          : '\uC790\uB8CC \uB4F1\uB85D \uB300\uAE30',
      orderDate: completedAt,
    );
    await _orderRepository.addOrder(order);
    await _orderRepository.addStatusHistory(
      StatusHistory(
        historyId: 'STATUS-$id-${completedAt.microsecondsSinceEpoch}',
        orderId: id,
        previousStatus: '',
        newStatus: order.status,
        changedBy: order.buyerId,
        changedAt: completedAt,
        description: '모의 결제가 완료되어 주문이 생성되었습니다.',
      ),
    );
    _orders = await _orderRepository.getOrders();
    completedOrderId = id;
    orderFlows[id] = PreviewOrderFlow(
      generalDesignAtOrder: productName == _previewOrderSeeds[1]['product']
          ? design
          : null,
      generalInkAtOrder: productName == _previewOrderSeeds[1]['product']
          ? ink
          : null,
    );
    selectedOrderId = id;
    selectedOrderProduct = productName;
    pendingPreviewOrderId = null;
    notifyListeners();
  }

  // 상태 변경 후 연결된 화면을 갱신합니다.
  void update(VoidCallback edit) {
    edit();
    unawaited(_syncOrderStatuses());
    notifyListeners();
  }

  Future<void> _syncOrderStatuses() async {
    for (final order in _orders) {
      final status = _expectedStatusForOrder(order.orderId);
      if (status != order.status) {
        await _orderRepository.updateOrderStatus(
          order.orderId,
          status,
          changedBy: role == '판매자' ? order.sellerId : order.buyerId,
          description: '주문 진행 상태가 변경되었습니다: $status',
        );
      }
    }
    _orders = await _orderRepository.getOrders();
    for (final order in _orders) {
      _statusHistoriesByOrder[order.orderId] = await _orderRepository
          .getStatusHistoriesByOrderId(order.orderId);
      _syncProgress(order.orderId);
    }
    notifyListeners();
  }
}

class PreviewOrderFlow {
  PreviewOrderFlow({
    this.sample = '',
    this.pendingSample = '',
    this.description = '도토리 그림을 도장면에 넣고 싶어요.',
    this.registered = false,
    this.started = false,
    this.generalDesignAtOrder,
    this.generalInkAtOrder,
  });

  // 구매자가 등록하는 자료 정보
  String sample;
  String pendingSample;
  String description;

  // 자료 등록 및 작업 시작 상태
  bool registered;
  bool submitted = false;
  bool started;
  DateTime? registeredAt;

  // 결제 시점의 일반 도장 옵션과 판매자의 제작 시작 상태입니다.
  final String? generalDesignAtOrder;
  final String? generalInkAtOrder;
  bool generalProductionStarted = false;

  // 판매자가 작성 중인 시안 정보
  String candidateASample = '';
  String candidateBSample = '';
  String bodySample = '';
  String stampSample = '';
  String proposalDescription = '';
  String revisionNote = '';

  // 후보 B 추가 여부
  bool hasCandidateB = false;

  // 구매자가 선택한 시안
  String selectedCandidate = 'A';
  String? selectedProposalId;
  int selectedProposalVersion = 0;

  // 시안 버전 및 등록 상태
  int proposalVersion = 0;
  bool proposalRegistered = false;
  DateTime? proposalRegisteredAt;

  // 이전 시안 보관
  final List<Map<String, Object>> proposalHistory = [];

  // 수정 요청 상태
  bool revisionRequested = false;

  // 시안 확정 정보
  bool proposalApproved = false;
  String approvedCandidate = '';
  Map<String, Object>? approvedProposal;
  int approvedVersion = 0;
  DateTime? approvedAt;

  // 등록된 최신 시안 정보
  Map<String, Object>? latestProposal;

  // 판매자가 작성 중인 완성품 자료 및 설명
  String finishedProductSample = '';
  String finishedProductDescription = '';

  // 완성품 등록 상태 및 버전
  bool finishedProductUploaded = false;
  int finishedProductVersion = 0;
  DateTime? finishedProductUploadedAt;

  // 최신 완성품 정보
  Map<String, Object>? latestFinishedProduct;

  // 완성품 버전별 등록 이력
  final List<Map<String, Object>> finishedProductHistory = [];

  // 구매자의 완성품 수정 요청
  bool finishedProductRevisionRequested = false;
  String finishedProductRevisionNote = '';

  // 구매자의 완성품 확정 정보
  bool finishedProductApproved = false;
  int finishedProductApprovedVersion = 0;
  DateTime? finishedProductApprovedAt;
  Map<String, Object>? approvedFinishedProduct;

  // 판매자가 기록하는 주문별 발송 상태입니다.
  bool shipped = false;
  DateTime? shippedAt;

  // 구매자가 기록하는 주문별 수령 상태입니다.
  bool received = false;
  DateTime? receivedAt;
  String productionBlockReasonDraft = '꼭지가 너무 얇아 파손 우려가 있어요.';
  String alternativeProposalDraft = '꼭지를 두껍게 연결한 형태로 제안드려요.';
  String productionBlockReason = '';
  String alternativeProposal = '';
  DateTime? alternativeSentAt;
  bool mockCanceled = false;
  DateTime? mockCanceledAt;
  final List<PreviewOrderRecord> productionRecords = [];
}

class PreviewOrderRecord {
  final String title, details;
  final DateTime createdAt;
  const PreviewOrderRecord({
    required this.title,
    required this.details,
    required this.createdAt,
  });
}

class PreviewFileAsset {
  final String id;
  final String orderId;
  final String family;
  final String category;
  final String title;
  final String sample;
  final String description;
  final int version;
  final String uploader;
  final DateTime? createdAt;
  final String? approvedBy;
  final DateTime? approvedAt;
  final String? samplePath;

  const PreviewFileAsset({
    required this.id,
    required this.orderId,
    required this.family,
    required this.category,
    required this.title,
    required this.sample,
    required this.description,
    required this.version,
    required this.uploader,
    this.createdAt,
    this.approvedBy,
    this.approvedAt,
    this.samplePath,
  });
}

final preview = PreviewState();

String won(int value) {
  final digits = value.toString();
  final out = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) out.write(',');
    out.write(digits[i]);
  }
  out.write('원');
  return out.toString();
}

String _formatOrderDate(DateTime value) =>
    value.toIso8601String().substring(0, 10).replaceAll('-', '.');

String _formatPreviewTime(DateTime value) =>
    '${value.month.toString().padLeft(2, '0')}.${value.day.toString().padLeft(2, '0')} '
    '${value.hour.toString().padLeft(2, '0')}:${value.minute.toString().padLeft(2, '0')}';

class ScreenInfo {
  final String id, title, group, description;
  const ScreenInfo(this.id, this.title, this.group, this.description);
}

class UiPage extends StatefulWidget {
  final String id, title, mode, action;
  final List<Widget> children;
  const UiPage({
    super.key,
    required this.id,
    required this.title,
    required this.children,
    this.mode = 'page',
    this.action = '',
  });
  @override
  State<UiPage> createState() => UiPageState();
}

class UiPageState extends State<UiPage> {
  final form = GlobalKey<FormState>();
  final message = TextEditingController();
  final proposalDescription = TextEditingController();
  final revisionNote = TextEditingController();
  final focus = FocusNode();
  bool collapsed = false;
  bool busy = false;
  String editingCandidate = 'A';
  int historyIndex = 0;
  final scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    proposalDescription.text = preview.selectedFlow.proposalDescription;

    // C01의 기본 입력값도 주문에 저장되도록 필드별로 초기화합니다.
    if (widget.id == 'C01') {
      for (final field in widget.children.whereType<UiField>()) {
        if (_checkoutFieldLabels.contains(field.label)) {
          preview.fields.putIfAbsent(field.label, () => field.initialValue);
        }
      }
    }

    // 상품별 옵션 화면에 맞는 상품을 설정합니다.
    if (widget.id == 'B07') {
      preview.product = '일반 도장';
    }

    if (widget.id == 'B08') {
      preview.product = '그림 맞춤 도장';
    }

    if (widget.id == 'B09') {
      preview.product = '전체 DIY 맞춤 도장';
    }

    preview.addListener(refresh);

    // 결제 처리 중 화면이 표시되면 모의 결제를 진행합니다.
    if (widget.id == 'C04') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          finishPayment();
        }
      });
    }
  }

  void refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    preview.removeListener(refresh);
    message.dispose();
    proposalDescription.dispose();
    revisionNote.dispose();
    focus.dispose();
    scroll.dispose();
    super.dispose();
  }

  void go(String id) {
    // Closing a sheet/dialog before pushing prevents stacked modals.
    if (widget.mode == 'sheet' || widget.mode == 'dialog') {
      final navigator = Navigator.of(context);
      if (ModalRoute.of(context) is PopupRoute) navigator.pop();
      navigator.pushNamed(id);
    } else {
      Navigator.of(context).pushNamed(id);
    }
  }

  void openOrder(String orderId) {
    preview.selectOrder(orderId);
    if (widget.id == 'D01') {
      go('D02');
      return;
    }
    if (widget.id == 'F01') {
      go(preview.selectedSellerRoute);
    }
  }

  void openBuyerConversation() {
    go(preview.selectedBuyerRoute);
  }

  // Change roles and discard the previous role's navigation history.
  void changeRole(String role) {
    preview.update(() => preview.role = role);
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(role == '판매자' ? 'F01' : 'B01', (route) => false);
  }

  // 모의 결제를 시작하고 결제 처리 화면으로 이동합니다.
  void processPayment() {
    // 결제 버튼의 중복 실행을 방지합니다.
    if (busy) return;

    preview.pendingPreviewOrderId ??= preview.startMockOrder();

    setState(() {
      busy = true;
    });

    // 결제 처리 중 화면으로 이동합니다.
    Navigator.of(context).pushReplacementNamed('C04');
  }

  // 모의 결제 처리 결과에 따라 화면을 이동합니다.
  Future<void> finishPayment() async {
    // 현재 선택된 모의 결제 결과를 저장합니다.
    final result = preview.paymentResult;

    // 결제 처리 과정을 시연하기 위해 잠시 대기합니다.
    await Future<void>.delayed(const Duration(seconds: 2));

    // 화면이 종료된 경우 추가 이동을 하지 않습니다.
    if (!mounted) return;

    if (result == '성공') {
      await preview.finishMockOrder(completedAt: DateTime.now());
    }
    if (!mounted) return;

    // 성공 또는 실패 화면으로 이동합니다.
    Navigator.of(context).pushReplacementNamed(result == '성공' ? 'C06' : 'C05');
  }

  void feedback(String value) {
    message.text = value;
    message.selection = TextSelection.collapsed(offset: value.length);
    focus.requestFocus();
  }

  // 구매자와 판매자의 주문 목록을 동일한 임시 데이터로 구성합니다.
  List<Widget> _includeAllPreviewOrders(List<Widget> children) {
    final filter = preview.orderFilterFor(widget.id);
    final orders = preview.allOrders
        .where((order) {
          final status = order['status'] as String;
          if (filter == '전체') return true;
          if (widget.id == 'D01') {
            if (filter == '도착') return status == '주문 완료';
            if (filter == '진행 중') {
              return !['주문 완료', '모의 취소'].contains(status);
            }
          } else if (widget.id == 'F01') {
            if (filter == '접수') {
              return ['자료 접수', '자료 등록 대기', '제작 대기'].contains(status);
            }
            if (filter == '확정 대기') {
              return ['시안 확인 중', '완성품 확인 중'].contains(status);
            }
            if (filter == '제작 중') {
              return ['시안 준비 중', '제작 중', '완성품 수정 중'].contains(status);
            }
          }
          return false;
        })
        .toList(growable: false);
    final result = <Widget>[
      // 기존 안내 문구와 상태 필터를 유지합니다.
      ...children.where((child) => child is! UiCard),
    ];

    // 모든 주문을 동일한 형식으로 표시합니다.
    if (orders.isEmpty) {
      final emptyMessage = filter == '전체'
          ? (widget.id == 'F01' ? '접수된 주문이 없어요.' : '주문이 없어요.')
          : '선택한 상태의 주문이 없어요.';
      result.add(UiNote(emptyMessage));
    }

    // 선택된 상태의 주문만 카드로 표시하며 원본 주문 목록은 유지합니다.
    for (final order in orders) {
      final orderId = order['id'] as String;
      result.add(
        UiCard(order['product'] as String, [
          UiBadge(preview.statusForOrder(orderId)),
          UiRow('주문번호', orderId),
          UiRow('주문일', _formatOrderDate(preview.orderDateFor(orderId))),
          UiRow('배송비 포함', won(order['total'] as int)),
          UiButton(
            widget.id == 'D01' ? '주문 상세 보기' : '제작 소통방 열기',
            secondary: true,
          ),
        ]),
      );
    }

    return result;
  }

  Future<void> act(String label) async {
    if (busy) return;
    final id = widget.id;
    // 취소 주문도 기존 자료 열람과 파일함 이동은 허용합니다.
    if (label == '파일함 열기' || label == '대화·자료 보기') {
      go('D03');
      return;
    }
    if (id == 'D03' || id == 'D04') {
      if (_actFileBox(label)) return;
    }
    if (id == 'F02' && label == '제작 불가 및 대안 제시') {
      if (preview.role != '판매자' ||
          !preview.canManageProductionIssue(preview.selectedOrderId)) {
        _showProposalMessage('자료 접수 후 제작을 시작하기 전까지만 대안을 안내할 수 있어요.');
        return;
      }
      go('F12');
      return;
    }
    if (id == 'F12' && label == '대안 안내 보내기') {
      final f = preview.selectedFlow;
      if (preview.role != '판매자' ||
          !preview.canManageProductionIssue(preview.selectedOrderId)) {
        _showProposalMessage('제작 시작 전 접수 단계의 주문만 대안을 안내할 수 있어요.');
        return;
      }
      if (f.alternativeSentAt != null) {
        _showProposalMessage('이 주문에는 이미 제작 불가 대안을 안내했어요.');
        return;
      }
      if (f.productionBlockReasonDraft.trim().isEmpty ||
          f.alternativeProposalDraft.trim().isEmpty) {
        _showProposalMessage('제작이 어려운 부분과 대안을 모두 입력해주세요.');
        return;
      }
      if (!await preview.saveProductionIssue(preview.selectedOrderId)) return;
      if (!mounted) return;
      return;
    }
    if (id == 'F12' && label == '협의 후 모의 취소') {
      final f = preview.selectedFlow;
      if (preview.role != '판매자' ||
          !preview.canManageProductionIssue(preview.selectedOrderId) ||
          f.alternativeSentAt == null) {
        _showProposalMessage('대안 안내 후 협의한 제작 전 주문만 취소할 수 있어요.');
        return;
      }
      preview.pendingMockCancelOrderId = preview.selectedOrderId;
      try {
        await openUiModal(context, 'F13', true);
      } finally {
        preview.pendingMockCancelOrderId = null;
      }
      if (!mounted) return;
      if (mounted && f.mockCanceled) go('G07');
      return;
    }
    if (id == 'F13' && label == '계속 제작 검토') {
      Navigator.of(context).maybePop();
      return;
    }
    if (id == 'F13' && label == '모의 취소 확정') {
      final f = preview.selectedFlow;
      if (preview.role != '판매자' ||
          preview.pendingMockCancelOrderId != preview.selectedOrderId ||
          !preview.canManageProductionIssue(preview.selectedOrderId) ||
          f.alternativeSentAt == null) {
        _showProposalMessage('해당 주문의 대안 안내와 취소 협의를 확인해주세요.');
        return;
      }
      if (!await preview.cancelMockOrder(preview.selectedOrderId)) return;
      if (!mounted) return;
      Navigator.of(context).pop();
      return;
    }

    // 배송 버튼은 일반 화면 이동보다 먼저 주문별 상태를 검사합니다.
    if (await _actDelivery(label)) return;
    if (!mounted) return;

    // 완성품 관련 버튼을 우선 처리합니다.
    if (await _actFinishedProduct(label)) return;
    if (!mounted) return;

    // 기존 시안 관련 버튼을 처리합니다.
    if (await _actProposal(label)) return;
    if (!mounted) return;

    if (label == '수정 요청' || label == '질문하기') {
      feedback(label == '수정 요청' ? '수정부분 문의 하기\n' : '완성품에 대해 질문드려요.\n');
      return;
    }
    if (id == 'E01' && label == '내장 샘플 선택') {
      preview.beginSampleSelection();
      await openUiModal(context, 'E02', false);
      if (!mounted) return;
      return;
    }
    if (id == 'E02' && label == '이 샘플 선택') {
      final flow = preview.selectedFlow;
      if (flow.pendingSample.isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('샘플을 먼저 선택해주세요.')));
        return;
      }
      preview.update(() {
        flow.sample = flow.pendingSample;
        flow.pendingSample = '';
      });
      Navigator.of(context).pop();
      return;
    }
    if (id == 'E02' && ['취소', '닫기'].contains(label)) {
      Navigator.of(context).maybePop();
      return;
    }
    if (label.contains('샘플 선택') || label == '내장 샘플 선택') {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (context) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  '내장 샘플 선택',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                for (final name in [
                  '그림 샘플 01',
                  '글씨 샘플 02',
                  '몸체 샘플 03',
                  '도장면 샘플 04',
                ])
                  ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.asset(
                        'assets/samples/acorn.jpg',
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(name),
                    subtitle: const Text('시연용 샘플 · 동일 도토리 원본'),
                    onTap: () {
                      preview.update(() => preview.sample = name);
                      Navigator.pop(context);
                    },
                  ),
              ],
            ),
          ),
        ),
      );
      if (!mounted) return;
      return;
    }

    // 상품에 맞는 옵션 선택 화면을 호출합니다.
    if (label == '구매하기') {
      final target = {'B03': 'B07', 'B04': 'B08', 'B05': 'B09'}[id];

      if (target == null) return;

      final productName = id == 'B03'
          ? '일반 도장'
          : id == 'B05'
          ? '전체 DIY 맞춤 도장'
          : '그림 맞춤 도장';

      // 이전 상품의 옵션 선택 정보를 초기화합니다.
      preview.resetProductOptions(productName);

      // 상품별 옵션창을 하단 모달로 표시합니다.
      await openUiModal(context, target, false);
      if (!mounted) return;
      return;
    }

    if (id == 'A02') {
      changeRole(label.contains('판매자') ? '판매자' : '구매자');
      return;
    }
    if (id == 'A05') {
      if (label == '역할 전환 확인') {
        changeRole(preview.role == '판매자' ? '구매자' : '판매자');
      } else {
        Navigator.of(context).maybePop();
      }
      return;
    }

    // 주문 정보 및 가입 정보의 필수 입력값을 검사합니다.
    if (['C01', 'C02', 'A03'].contains(id)) {
      final isValid = form.currentState?.validate() ?? false;

      if (!isValid) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('입력한 정보를 다시 확인해주세요.')));
        return;
      }
    }

    if (id == 'A03') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('입력 형식을 확인했어요. 실제 계정은 생성하지 않아요.')),
      );
      return;
    }
    if (id == 'E01' && label == '자료 올리기') {
      final flow = preview.selectedFlow;
      if (flow.registered) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('이미 등록한 자료예요. 중복 등록은 할 수 없어요.')),
        );
        return;
      }
      if (flow.sample.isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('먼저 내장 샘플을 선택해주세요.')));
        return;
      }
      final registered = await preview.registerSelectedSource();
      if (!mounted) return;
      if (!registered) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('자료 등록을 완료하지 못했어요. 주문과 자료를 확인해주세요.')),
        );
        return;
      }
      go('E03');
      return;
    }
    if (id == 'F02' && label == '작업 시작') {
      final flow = preview.selectedFlow;
      if (!flow.registered) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('구매자가 자료를 등록한 뒤 작업을 시작할 수 있어요.')),
        );
        return;
      }
      if (flow.started) return;
      preview.update(() => flow.started = true);
      go(preview.selectedOrderProduct == '전체 DIY 맞춤 도장' ? 'F04' : 'F03');
      return;
    }

    if (label == '후보 추가') {
      if (id == 'F03') {
        final flow = preview.selectedFlow;
        preview.update(() => flow.hasCandidateB = true);
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('후보 B는 판매자 시안 작성 화면에서 추가할 수 있어요.')),
      );
      return;
    }

    // 상품별 필수 옵션이 선택되었는지 확인합니다.
    if (['B07', 'B08', 'B09'].contains(id) && label == '주문 정보 입력') {
      if (!preview.hasRequiredOptions) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('필수 옵션을 모두 선택해주세요.')));
        return;
      }
    }

    // 모의 결제 버튼을 누르면 결제 처리를 시작합니다.
    if (id == 'C03' && label.contains('모의 결제')) {
      processPayment();
      return;
    }

    // 결제 실패 시 기존 정보를 유지하며 다시 시도합니다.
    if (id == 'C05' && label == '다시 시도') {
      Navigator.of(context).pushReplacementNamed('C03');
      return;
    }

    // 주문 완료 후 상품별 소통방으로 이동합니다.
    if (id == 'C06' && label == '제작 소통방으로') {
      Navigator.of(context).pushNamedAndRemoveUntil(
        preview.product == '일반 도장' ? 'E17' : 'E01',
        (route) => route.settings.name == 'B01' || route.isFirst,
      );
      return;
    }

    if (id == 'D02' &&
        ['소통방으로 이동', '소통방 열기', '제작 소통방으로', '제작 소통방 열기'].contains(label)) {
      openBuyerConversation();
      return;
    }

    final route = routeFor(id, label);
    if (route != null) {
      if (['E07', 'E12', 'E15', 'F10', 'F13'].contains(route)) {
        await openUiModal(context, route, true);
        if (!mounted) return;
      } else {
        go(route);
      }
      return;
    }
    if (label.contains('돌아') ||
        label.contains('다시 살펴') ||
        label.contains('아직 받지')) {
      Navigator.of(context).maybePop();
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('UI 예시 화면입니다. 전체 UI 메뉴에서 관련 상태를 확인할 수 있어요.'),
      ),
    );
  }

  // 발송과 수령 확인을 주문별 임시 상태로 처리합니다.
  Future<bool> _actDelivery(String label) async {
    final id = widget.id;
    final isDeliveryMutation =
        (id == 'F09' && label == '발송하기') ||
        (id == 'F10' && label == '발송 완료로 처리') ||
        (id == 'E14' && label == '도착 확인') ||
        (id == 'E15' && label == '네, 받았어요');
    if (preview.selectedFlow.mockCanceled && isDeliveryMutation) {
      _showProposalMessage('모의 취소된 주문은 발송하거나 도착 처리할 수 없어요.');
      return true;
    }

    // 판매자만 발송 확인 모달을 열 수 있습니다.
    if (id == 'F09' && label == '발송하기') {
      if (preview.role != '판매자') {
        _showProposalMessage('판매자만 발송할 수 있어요.');
        return true;
      }

      final orderId = preview.selectedOrderId;
      final flow = preview.flowFor(orderId);
      if (!flow.finishedProductApproved ||
          flow.approvedFinishedProduct == null ||
          flow.shipped ||
          flow.received) {
        _showProposalMessage('완성품 확정 후 한 번만 발송할 수 있어요.');
        return true;
      }
      if (preview.pendingDeliveryOrderId != null) {
        _showProposalMessage('이미 배송 확인 창이 열려 있어요.');
        return true;
      }

      // 모달을 열기 전에 주문 정보를 기록하고 한 번만 호출합니다.
      preview.pendingDeliveryOrderId = orderId;
      preview.pendingDeliveryModalId = 'F10';
      try {
        await openUiModal(context, 'F10', true);
      } finally {
        preview.pendingDeliveryOrderId = null;
        preview.pendingDeliveryModalId = null;
      }

      if (mounted && flow.shipped) go('F11');
      return true;
    }

    // 구매자만 도착 확인 모달을 열 수 있습니다.
    if (id == 'E14' && label == '도착 확인') {
      if (preview.role != '구매자') {
        _showProposalMessage('구매자만 도착을 확인할 수 있어요.');
        return true;
      }

      final orderId = preview.selectedOrderId;
      final flow = preview.flowFor(orderId);
      if (!flow.shipped || flow.shippedAt == null || flow.received) {
        _showProposalMessage('발송된 주문만 도착 확인할 수 있어요.');
        return true;
      }
      if (preview.pendingDeliveryOrderId != null) {
        _showProposalMessage('이미 배송 확인 창이 열려 있어요.');
        return true;
      }

      // 모달을 열기 전에 주문 정보를 기록하고 한 번만 호출합니다.
      preview.pendingDeliveryOrderId = orderId;
      preview.pendingDeliveryModalId = 'E15';
      try {
        await openUiModal(context, 'E15', true);
      } finally {
        preview.pendingDeliveryOrderId = null;
        preview.pendingDeliveryModalId = null;
      }

      if (mounted && flow.received) go('E16');
      return true;
    }

    // F10/E15을 직접 열어도 대상 주문이 없으면 상태를 바꿀 수 없습니다.
    if (id == 'F10' && label == '발송 완료로 처리') {
      final orderId = preview.pendingDeliveryOrderId;
      if (preview.role != '판매자' ||
          preview.pendingDeliveryModalId != 'F10' ||
          orderId == null ||
          orderId != preview.selectedOrderId) {
        _showProposalMessage('발송 확인은 해당 주문의 판매자만 진행할 수 있어요.');
        return true;
      }

      final flow = preview.flowFor(orderId);
      final approved = flow.approvedFinishedProduct;
      final approvedVersion = approved?['version'] as int?;
      if (!flow.finishedProductApproved ||
          approved == null ||
          approvedVersion != flow.finishedProductApprovedVersion ||
          flow.shipped ||
          flow.received) {
        _showProposalMessage('확정된 완성품이 있는 미발송 주문만 처리할 수 있어요.');
        return true;
      }

      if (!await preview.changeDeliveryStatus(orderId, arrival: false)) {
        return true;
      }
      if (!mounted) return true;
      Navigator.of(context).pop();
      return true;
    }

    if (id == 'E15' && label == '네, 받았어요') {
      final orderId = preview.pendingDeliveryOrderId;
      if (preview.role != '구매자' ||
          preview.pendingDeliveryModalId != 'E15' ||
          orderId == null ||
          orderId != preview.selectedOrderId) {
        _showProposalMessage('도착 확인은 해당 주문의 구매자만 진행할 수 있어요.');
        return true;
      }

      final flow = preview.flowFor(orderId);
      if (!flow.shipped || flow.shippedAt == null || flow.received) {
        _showProposalMessage('발송된 주문만 한 번 도착 확인할 수 있어요.');
        return true;
      }

      if (!await preview.changeDeliveryStatus(orderId, arrival: true)) {
        return true;
      }
      if (!mounted) return true;
      Navigator.of(context).pop();
      return true;
    }

    // 확인 모달 취소는 주문 상태를 바꾸지 않고 모달만 닫습니다.
    if ((id == 'F10' && label == '돌아가기') ||
        (id == 'E15' && label == '아직 받지 못했어요')) {
      Navigator.of(context).maybePop();
      return true;
    }

    return false;
  }

  // 완성품 관련 버튼의 동작을 처리합니다.
  Future<bool> _actFinishedProduct(String label) async {
    final id = widget.id;
    final flow = preview.selectedFlow;
    final isFinishedProductMutation =
        (id == 'F06' && label == '제작 시작') ||
        (['F06', 'F08'].contains(id) &&
            ['완성품 등록', '완성품 수정본 등록'].contains(label)) ||
        (id == 'F07' &&
            (label.contains('샘플 선택') ||
                ['완성품 등록', '완성품 수정본 등록'].contains(label))) ||
        (id == 'E11' && ['완성품 수정 요청', '완성품 확정'].contains(label)) ||
        (id == 'E12' && label == '완성품 확정');
    if (flow.mockCanceled && isFinishedProductMutation) {
      _showProposalMessage('모의 취소된 주문은 제작하거나 완성품을 승인할 수 없어요.');
      return true;
    }

    // 완성품 제작이 가능한 주문인지 확인합니다.
    final isGeneral = preview.selectedOrderProduct == '일반 도장';
    final canProduce = isGeneral
        ? flow.generalProductionStarted
        : flow.proposalApproved;

    // 판매자 전용 완성품 관리 화면
    const sellerFinishedRoutes = ['F06', 'F07', 'F08'];

    // 구매자 전용 완성품 확인 화면
    const buyerFinishedRoutes = ['E10', 'E11', 'E12', 'E13'];

    // 역할에 맞지 않는 화면에서는 관련 버튼을 처리하지 않습니다.
    if (sellerFinishedRoutes.contains(id) && preview.role != '판매자') {
      _showProposalMessage('판매자만 이용할 수 있는 화면입니다.');
      return true;
    }

    if (buyerFinishedRoutes.contains(id) && preview.role != '구매자') {
      _showProposalMessage('구매자만 이용할 수 있는 화면입니다.');
      return true;
    }

    // 일반 도장은 판매자가 F06에서 한 번만 제작을 시작합니다.
    if (id == 'F06' && label == '제작 시작') {
      if (!isGeneral) {
        _showProposalMessage('일반 도장 주문에서만 제작을 시작할 수 있어요.');
        return true;
      }

      if (flow.generalProductionStarted) {
        _showProposalMessage('이미 제작을 시작한 주문이에요.');
        return true;
      }

      if (!await preview.startGeneralProduction(preview.selectedOrderId)) {
        return true;
      }
      _showProposalMessage('일반 도장 제작을 시작했어요.');
      return true;
    }

    // 판매자의 완성품 등록 및 수정본 작성 화면
    if (id == 'F06' || id == 'F08') {
      if (label == '완성품 등록' || label == '완성품 수정본 등록') {
        if (preview.role != '판매자') {
          return true;
        }

        // 이미 확정된 완성품은 변경할 수 없습니다.
        if (flow.finishedProductApproved) {
          _showProposalMessage('이미 구매자가 확정한 완성품입니다.');
          return true;
        }

        // 맞춤 도장은 시안 확정 후 제작할 수 있습니다.
        if (!canProduce) {
          _showProposalMessage('시안 확정 후 완성품을 등록할 수 있어요.');
          return true;
        }

        go('F07');
        return true;
      }
    }

    // 판매자의 완성품 등록 화면
    if (id == 'F07') {
      if (preview.role != '판매자') {
        return true;
      }

      if (label.contains('샘플 선택') ||
          label == '완성품 등록' ||
          label == '완성품 수정본 등록') {
        if (!canProduce) {
          _showProposalMessage('시안 확정 후 완성품을 등록할 수 있어요.');
          return true;
        }

        if (flow.finishedProductApproved) {
          _showProposalMessage('이미 확정된 완성품은 수정할 수 없어요.');
          return true;
        }
      }

      // 완성품 샘플 선택
      if (label.contains('샘플 선택')) {
        await _pickFinishedProductSample();
        return true;
      }

      // 완성품 또는 수정본 등록
      if (label == '완성품 등록' || label == '완성품 수정본 등록') {
        // 필수 자료 선택 여부 확인
        if (flow.finishedProductSample.trim().isEmpty) {
          _showProposalMessage('완성품 샘플을 먼저 선택해주세요.');
          return true;
        }

        // 기존 완성품과 동일한 자료의 중복 등록 방지
        final latest = flow.latestFinishedProduct;

        if (flow.finishedProductUploaded &&
            !flow.finishedProductRevisionRequested &&
            latest?['sample'] == flow.finishedProductSample &&
            latest?['description'] == flow.finishedProductDescription.trim()) {
          _showProposalMessage('이미 등록된 완성품입니다.');
          return true;
        }

        final nextVersion = await preview.registerFinishedProduct(
          preview.selectedOrderId,
        );
        if (nextVersion == null) return true;

        _showProposalMessage('완성품 v$nextVersion을 등록했어요.');

        go('F08');
        return true;
      }
    }

    // 구매자의 완성품 확인 화면
    if (id == 'E11') {
      if (preview.role != '구매자') {
        return true;
      }

      // 완성품 수정 요청
      if (label == '완성품 수정 요청') {
        if (!flow.finishedProductUploaded ||
            flow.latestFinishedProduct == null ||
            flow.finishedProductApproved ||
            flow.finishedProductRevisionRequested) {
          _showProposalMessage('현재 완성품은 수정 요청할 수 없어요.');
          return true;
        }

        await _requestFinishedProductRevision();
        return true;
      }

      // 완성품 확정 확인 화면으로 이동
      if (label == '완성품 확정') {
        if (!flow.finishedProductUploaded ||
            flow.latestFinishedProduct == null ||
            flow.finishedProductRevisionRequested ||
            flow.finishedProductApproved) {
          _showProposalMessage('현재 완성품은 확정할 수 없어요.');
          return true;
        }

        // 확정 모달을 열 당시의 주문 번호와 버전을 기록합니다.
        preview.pendingFinishedProductOrderId = preview.selectedOrderId;

        preview.pendingFinishedProductVersion = flow.finishedProductVersion;

        try {
          await openUiModal(context, 'E12', true);
        } finally {
          // 모달이 닫히면 임시 확정 정보를 초기화합니다.
          preview.pendingFinishedProductOrderId = null;
          preview.pendingFinishedProductVersion = null;
        }

        return true;
      }
    }

    // 구매자의 완성품 최종 확정 화면
    if (id == 'E12') {
      if (label == '취소' || label == '닫기' || label == '다시 살펴보기') {
        Navigator.of(context).maybePop();
        return true;
      }

      if (label == '완성품 확정') {
        if (preview.role != '구매자') {
          return true;
        }

        final latest = flow.latestFinishedProduct;

        // 최신 완성품만 확정할 수 있습니다.
        if (!flow.finishedProductUploaded ||
            latest == null ||
            flow.finishedProductVersion == 0 ||
            latest['version'] != flow.finishedProductVersion ||
            flow.finishedProductRevisionRequested ||
            flow.finishedProductApproved ||
            preview.pendingFinishedProductOrderId != preview.selectedOrderId ||
            preview.pendingFinishedProductVersion !=
                flow.finishedProductVersion) {
          _showProposalMessage('현재 등록된 최신 완성품만 확정할 수 있어요.');
          return true;
        }

        if (!await preview.approveFinishedProduct(
          preview.selectedOrderId,
          preview.pendingFinishedProductVersion!,
        )) {
          return true;
        }

        _showProposalMessage('완성품을 확정했어요. 발송을 기다려주세요.');

        go('E13');
        return true;
      }
    }

    // 완성품 관련 버튼이 아닌 경우 기존 처리 방식 사용
    return false;
  }

  // 판매자가 완성품 샘플을 선택합니다.
  Future<void> _pickFinishedProductSample() async {
    final flow = preview.selectedFlow;

    const choices = ['그림 샘플 01', '글씨 샘플 02', '몸체 샘플 03', '도장면 샘플 04'];

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '완성품 샘플 선택',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              for (final name in choices)
                ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      'assets/samples/acorn.jpg',
                      width: 44,
                      height: 44,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(name),
                  subtitle: const Text('시연용 완성품 자료'),
                  onTap: () {
                    if (!flow.finishedProductApproved) {
                      preview.update(() {
                        flow.finishedProductSample = name;
                      });
                    }

                    Navigator.pop(sheetContext);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  // 구매자가 완성품 수정 요청 내용을 입력합니다.
  Future<void> _requestFinishedProductRevision() async {
    final flow = preview.selectedFlow;
    final orderId = preview.selectedOrderId;
    String requestText = '';

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('완성품 수정 요청'),
        content: TextField(
          minLines: 3,
          maxLines: 5,
          decoration: const InputDecoration(
            labelText: '수정 요청 내용',
            hintText: '수정이 필요한 부분을 적어주세요.',
          ),
          onChanged: (value) {
            requestText = value;
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () {
              if (requestText.trim().isEmpty) {
                return;
              }

              Navigator.pop(dialogContext, requestText.trim());
            },
            child: const Text('수정 요청 보내기'),
          ),
        ],
      ),
    );

    if (!mounted || result == null) return;

    // 수정 요청을 작성하는 동안 주문이 변경되었는지 확인합니다.
    if (preview.selectedOrderId != orderId ||
        flow.finishedProductApproved ||
        flow.finishedProductRevisionRequested) {
      return;
    }

    if (!await preview.requestFinishedProductRevision(orderId, result)) return;

    _showProposalMessage('완성품 수정 요청을 전달했어요.');
  }

  // 일반 도장 주문 상태를 전용 5단계 진행표 위치로 변환합니다.
  int _generalStampProgressStage(PreviewOrderFlow flow) {
    if (flow.received) return 4;
    if (flow.shipped) return 3;
    if (flow.finishedProductUploaded ||
        flow.finishedProductRevisionRequested ||
        flow.finishedProductApproved) {
      return 2;
    }
    if (flow.generalProductionStarted) return 1;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final chat = widget.mode == 'chat';
    final nodes = widget.children;
    final isGeneralStampOrder = preview.selectedOrderProduct == '일반 도장';
    const generalStampProgressLabels = <String>[
      '제작 대기',
      '제작 중',
      '완성품 확인',
      '배송 중',
      '도착',
    ];
    final pageChildren = chat
        ? nodes.where((w) => w is! UiProgress).toList()
        : nodes;
    final rest = ['D01', 'F01'].contains(widget.id)
        ? _includeAllPreviewOrders(pageChildren)
        : pageChildren;
    // 시안 관련 화면
    const proposalRoutes = [
      'E05',
      'E06',
      'E07',
      'E08',
      'E09',
      'F03',
      'F04',
      'F05',
    ];

    // 제작 및 완성품 관련 화면
    const finishedProductRoutes = [
      'E10',
      'E11',
      'E12',
      'E13',
      'E17',
      'F06',
      'F07',
      'F08',
    ];
    const deliveryRoutes = ['F09', 'F10', 'F11', 'E14', 'E15', 'E16'];

    // 관련 화면은 선택된 주문이 일반 도장일 때 동일한 진행표를 사용합니다.
    const generalProgressRoutes = [
      'E10',
      'E11',
      'E12',
      'E13',
      'E17',
      'F06',
      'F07',
      'F08',
      'F09',
      'F10',
      'F11',
      'E14',
      'E15',
      'E16',
    ];
    final showGeneralProgress =
        isGeneralStampOrder && generalProgressRoutes.contains(widget.id);
    final progress = showGeneralProgress
        ? <UiProgress>[
            UiProgress(
              generalStampProgressLabels,
              _generalStampProgressStage(preview.selectedFlow),
            ),
          ]
        : nodes.whereType<UiProgress>().toList();

    // 주문별 정보가 표시되는 화면인지 확인합니다.
    final isFinishedProductPage = finishedProductRoutes.contains(widget.id);
    final isDeliveryPage = deliveryRoutes.contains(widget.id);

    // 기존 시안 관련 예시 카드 및 버튼을 제외합니다.
    final proposalBaseContent = proposalRoutes.contains(widget.id)
        ? rest.where((child) => child is! UiCard && child is! UiButton).toList()
        : rest;

    // 완성품 화면에서는 고정된 예시 정보를 제외합니다.
    // 기존 제작 진행 표시 및 기본 레이아웃은 유지합니다.
    final isFileBoxRoute = widget.id == 'D03' || widget.id == 'D04';
    final displayContent = isFileBoxRoute
        ? widget.id == 'D03'
              ? _buildFileBoxPanel()
              : _buildFileDetailPanel()
        : widget.id == 'G07' || showGeneralProgress
        ? <Widget>[]
        : isFinishedProductPage || isDeliveryPage
        ? proposalBaseContent.whereType<UiProgress>().toList()
        : proposalBaseContent;
    final body = Form(
      key: form,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 1000;
          final inner = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (chat && progress.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text(
                          '제작 진행',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      TextButton(
                        onPressed: () => setState(() => collapsed = !collapsed),
                        child: Text(collapsed ? '펼치기' : '접기'),
                      ),
                    ],
                  ),
                ),
                if (!collapsed) ...progress,
              ],
              Expanded(
                child: ListView(
                  controller: scroll,
                  padding: const EdgeInsets.all(20),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  children: [
                    if (widget.mode == 'desktop' && !wide)
                      const UiNote('좁은 화면에서는 세로 배치로 전환해요.'),
                    if (showGeneralProgress && !chat) ...progress,
                    if (widget.id == 'E01' &&
                        preview.selectedFlow.sample.isNotEmpty)
                      UiNote('선택한 자료: ${preview.selectedFlow.sample} · 등록 전'),
                    if (widget.id == 'E01' && preview.selectedFlow.registered)
                      const UiNote('이 주문은 이미 자료가 등록되어 있어요.'),
                    // 기존 시안 작성 화면의 샘플 정보
                    if (preview.sample.isNotEmpty &&
                        ['F03', 'F04'].contains(widget.id))
                      UiNote('선택한 자료: ${preview.sample} · 아직 등록되지 않았어요.'),

                    // 주문별 시안, 완성품, 배송 화면을 동적으로 구성합니다.
                    if (isDeliveryPage)
                      ..._buildDeliveryPanel()
                    else if (isFinishedProductPage)
                      ..._buildFinishedProductPanel()
                    else
                      ..._buildProposalPanel(),

                    if (widget.id == 'G07')
                      UiCard('모의 취소 주문', [
                        UiBadge(preview.selectedOrderStatus),
                        UiRow('주문번호', preview.selectedOrderId),
                        UiRow('상품', preview.selectedOrderProduct),
                        UiRow('모의 결제 기록', won(preview.selectedOrderTotal)),
                        if (preview.selectedFlow.mockCanceledAt != null)
                          UiRow(
                            '취소 시각',
                            _formatPreviewTime(
                              preview.selectedFlow.mockCanceledAt!,
                            ),
                          ),
                        const UiButton('제작·발송할 수 없어요', disabled: true),
                        const UiNote('실제 결제 취소나 환불은 발생하지 않아요.'),
                      ]),
                    if (widget.id == 'G07') ...[
                      UiButton(
                        '기존 소통방 보기',
                        secondary: true,
                        onPressed: () => go(preview.canceledConversationRoute),
                      ),
                      UiButton(
                        '파일함 열기',
                        secondary: true,
                        onPressed: () => go('D03'),
                      ),
                    ],
                    if (preview.role == '구매자' &&
                        preview.selectedFlow.alternativeSentAt != null &&
                        [
                          'E01',
                          'E03',
                          'E04',
                          'E05',
                          'E06',
                          'E10',
                          'E11',
                          'E12',
                          'E13',
                          'E14',
                          'E15',
                          'E16',
                          'E17',
                        ].contains(widget.id))
                      UiCard('판매자의 제작 불가 안내', [
                        UiRow(
                          '제작이 어려운 부분',
                          preview.selectedFlow.productionBlockReason,
                        ),
                        UiRow(
                          '제안 대안',
                          preview.selectedFlow.alternativeProposal,
                        ),
                        if (preview.selectedFlow.alternativeSentAt != null)
                          UiRow(
                            '안내 시각',
                            _formatPreviewTime(
                              preview.selectedFlow.alternativeSentAt!,
                            ),
                          ),
                        const UiNote('대안을 확인하고 판매자와 협의해주세요.'),
                      ]),
                    if ([
                      'E01',
                      'E17',
                      'F02',
                      'F06',
                      'F12',
                      'G07',
                    ].contains(widget.id))
                      for (final record
                          in preview.selectedFlow.productionRecords)
                        UiCard(record.title, [
                          UiText(record.details, level: 0),
                          UiRow('기록 시각', _formatPreviewTime(record.createdAt)),
                        ]),

                    // 기존 화면 구성 표시
                    ...displayContent,
                    if (chat)
                      for (final m in preview.messagesForOrder(
                        preview.selectedOrderId,
                      ))
                        UiBubble(
                          m.content,
                          mine: preview.isCurrentUserMessage(m),
                        ),
                  ],
                ),
              ),

              // 별도의 주문별 UI가 구성된 화면에서는
              // 기존 하단 버튼을 중복 표시하지 않습니다.
              if (widget.action.isNotEmpty &&
                  !proposalRoutes.contains(widget.id) &&
                  !isFinishedProductPage &&
                  !isDeliveryPage)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
                  child: UiButton(
                    widget.action,
                    disabled:
                        widget.id == 'B11' ||
                        (['B07', 'B08', 'B09'].contains(widget.id) &&
                            !preview.hasRequiredOptions),
                  ),
                ),

              if (chat) _composer(),
            ],
          );
          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: wide && widget.mode == 'desktop' ? 1300 : 680,
              ),
              child: inner,
            ),
          );
        },
      ),
    );

    return PopScope(
      // 결제 처리 중에는 이전 화면으로 이동하지 못하도록 합니다.
      canPop: widget.id != 'C04',

      child: UiScope(
        state: this,
        child: Scaffold(
          backgroundColor: ivory,
          appBar: AppBar(
            title: Text(
              chat
                  ? '도토리 공방'
                  : widget.id == 'D02'
                  ? '${preview.selectedOrderProduct} 주문 상세'
                  : widget.title,
            ),

            // 결제 처리 중에는 뒤로 가기 버튼을 표시하지 않습니다.
            automaticallyImplyLeading: widget.id != 'C04',

            actions: [
              if (chat)
                TextButton(
                  onPressed: () => go('D03'),
                  child: const Text('파일함'),
                ),

              if (widget.id != 'C04' && uiCatalogEnabled)
                IconButton(
                  tooltip: '전체 UI 69개',
                  icon: const Icon(Icons.dashboard_outlined),
                  onPressed: () => Navigator.of(context).pushNamed('/catalog'),
                ),
            ],
          ),
          body: SafeArea(child: body),
          bottomNavigationBar: _buildBottomNavigation(),
        ),
      ),
    );
  }

  // D03에서 선택한 자료의 상세 화면으로 이동합니다.
  void _openPreviewFile(PreviewFileAsset file) {
    preview.update(() => preview.selectFile(file));
    go('D04');
  }

  // 파일함의 탭과 자료 상세 화면의 버튼을 처리합니다.
  bool _actFileBox(String label) {
    if (widget.id == 'D03' && label == '자료 상세 보기') {
      final file = preview.selectedFile;
      if (file != null) _openPreviewFile(file);
      return true;
    }
    if (widget.id == 'D04' &&
        ['선택하고 돌아가기', '파일함으로 돌아가기', '돌아가기'].contains(label)) {
      go('D03');
      return true;
    }
    if (widget.id == 'D04' && label.startsWith('버전 열기 · ')) {
      final fileId = label.substring('버전 열기 · '.length);
      final matches = preview
          .filesForOrder(preview.selectedOrderId)
          .where((item) => item.id == fileId)
          .toList();
      if (matches.isNotEmpty) {
        preview.update(() => preview.selectFile(matches.first));
      }
      return true;
    }
    return false;
  }

  String _previewFileTime(DateTime? value) =>
      value == null ? '기록 없음' : _formatPreviewTime(value);

  // D03은 선택 주문의 자료만 유형별로 모아 보여줍니다.
  List<Widget> _buildFileBoxPanel() {
    final orderId = preview.selectedOrderId;
    final files = preview.filesForOrder(orderId);
    final category = preview.selectedFileCategory;
    final visible = category == '확정본'
        ? files.where((file) => file.approvedAt != null).toList()
        : files.where((file) => file.category == category).toList();
    return [
      UiCard('주문별 파일함 · $orderId', [
        UiRow('상품', preview.selectedOrderProduct),
        UiBadge(preview.selectedOrderStatus),
        UiNote(
          preview.selectedFlow.mockCanceled
              ? '모의 취소 주문의 기존 자료와 이력은 계속 열람할 수 있어요.'
              : '구매자와 판매자가 같은 주문의 자료를 확인해요.',
        ),
      ]),
      const UiTabs(<String>['구매자 자료', '시안', '확정본', '완성품']),
      if (visible.isEmpty)
        UiCard('등록된 자료가 없어요', [
          UiNote('$category 자료가 아직 등록되지 않았어요.'),
          UiButton(
            '소통방으로 돌아가기',
            secondary: true,
            onPressed: () => go(
              preview.role == '판매자'
                  ? preview.selectedSellerRoute
                  : preview.selectedBuyerRoute,
            ),
          ),
        ]),
      for (final file in visible)
        UiCard('${file.title} · v${file.version}', [
          UiBadge(file.category),
          UiArt(
            file.sample,
            samplePath: file.samplePath,
            onTap: () => _openPreviewFile(file),
          ),
          UiRow('자료 ID', file.id),
          UiRow('버전', 'v${file.version}'),
          UiRow('등록자', file.uploader),
          UiRow('등록 시각', _previewFileTime(file.createdAt)),
          UiRow('확정자', file.approvedBy ?? '미확정'),
          UiRow('확정 시각', _previewFileTime(file.approvedAt)),
          UiButton(
            '자료 상세 보기',
            secondary: true,
            onPressed: () => _openPreviewFile(file),
          ),
        ]),
    ];
  }

  // D04는 선택 자료의 ID, 버전, 등록 및 확정 이력을 표시합니다.
  List<Widget> _buildFileDetailPanel() {
    final file = preview.selectedFile;
    if (file == null) {
      return [
        UiCard('자료를 찾을 수 없어요', [
          const UiNote('파일함에서 주문 자료를 선택해주세요.'),
          const UiButton('파일함으로 돌아가기', secondary: true),
        ]),
      ];
    }
    final versions =
        preview
            .filesForOrder(file.orderId)
            .where((item) => item.family == file.family)
            .toList()
          ..sort((a, b) => a.version.compareTo(b.version));
    return [
      UiCard('${file.title} · ${file.orderId}', [
        UiBadge(file.category),
        UiArt(file.sample, samplePath: file.samplePath),
        if (file.description.isNotEmpty) UiNote(file.description),
      ]),
      UiCard('자료 정보', [
        UiRow('자료 ID', file.id),
        UiRow('주문번호', file.orderId),
        UiRow('자료 유형', file.category),
        UiRow('버전', 'v${file.version}'),
        UiRow('등록자', file.uploader),
        UiRow('등록 시각', _previewFileTime(file.createdAt)),
        UiRow('확정자', file.approvedBy ?? '미확정'),
        UiRow('확정 시각', _previewFileTime(file.approvedAt)),
        const UiNote('같은 주문의 구매자와 판매자가 이 자료를 함께 확인할 수 있어요.'),
      ]),
      if (versions.length > 1)
        UiCard('이전 버전 및 등록 이력', [
          for (final version in versions)
            UiButton(
              '버전 열기 · ${version.id}',
              secondary: true,
              disabled: version.id == file.id,
              onPressed: () =>
                  preview.update(() => preview.selectFile(version)),
            ),
        ]),
    ];
  }

  Future<bool> _actProposal(String label) async {
    final id = widget.id;
    final isSellerDraft = id == 'F03' || id == 'F04';
    final flow = preview.selectedFlow;
    final isProposalMutation =
        (isSellerDraft &&
            (label.contains('샘플 선택') ||
                label == '내장 샘플 선택' ||
                label.contains('후보') ||
                ['시안 등록', '시안 등록하기', '구매자에게 시안 전달'].contains(label))) ||
        (['E05', 'E06'].contains(id) &&
            (label.contains('선택') ||
                label.contains('확정') ||
                label.contains('수정 요청'))) ||
        (id == 'E07' && (label.contains('확정') || label.contains('승인'))) ||
        (id == 'E08' &&
            (label.contains('요청 보내기') || label.contains('수정 요청 전송')));
    if (flow.mockCanceled && isProposalMutation) {
      _showProposalMessage('모의 취소된 주문은 시안을 등록하거나 승인할 수 없어요.');
      return true;
    }

    if (isSellerDraft && (label.contains('샘플 선택') || label == '내장 샘플 선택')) {
      final target = label.contains('몸체')
          ? 'body'
          : label.contains('도장면')
          ? 'stamp'
          : label.contains('후보 B')
          ? 'B'
          : label.contains('후보 A')
          ? 'A'
          : editingCandidate;
      await _pickProposalSample(target);
      return true;
    }
    if (isSellerDraft && label.contains('후보 A')) {
      if (id != 'F03') return true;
      setState(() => editingCandidate = 'A');
      return true;
    }
    if (isSellerDraft && label.contains('후보 B')) {
      if (id != 'F03') return true;
      preview.update(() => flow.hasCandidateB = true);
      setState(() => editingCandidate = 'B');
      return true;
    }
    if (isSellerDraft &&
        (label == '시안 등록' || label == '시안 등록하기' || label == '구매자에게 시안 전달')) {
      final missing = <String>[];
      if (id == 'F04') {
        if (flow.bodySample.trim().isEmpty) missing.add('DIY 몸체 샘플');
        if (flow.stampSample.trim().isEmpty) missing.add('도장면 샘플');
      }
      if (id == 'F03') {
        if (flow.candidateASample.trim().isEmpty) missing.add('후보 A 샘플');
        if (flow.hasCandidateB && flow.candidateBSample.trim().isEmpty) {
          missing.add('후보 B 샘플');
        }
      }
      if (missing.isNotEmpty) {
        _showProposalMessage('필수 자료를 선택해주세요: ${missing.join(', ')}');
        return true;
      }
      final previousApproval = flow.proposalApproved;
      final nextVersion = await preview.registerProposal(
        candidateASample: flow.candidateASample,
        candidateBSample: flow.candidateBSample,
        hasCandidateB: flow.hasCandidateB,
        bodySample: flow.bodySample,
        stampSample: flow.stampSample,
        description: flow.proposalDescription.trim(),
      );
      if (!mounted) return true;
      if (nextVersion == null) {
        _showProposalMessage('시안 등록을 완료하지 못했어요. 주문 상태를 확인해주세요.');
        return true;
      }
      _showProposalMessage(
        previousApproval
            ? '수정 시안 v$nextVersion을 등록했어요. 새 시안을 다시 확인해주세요.'
            : '시안 v$nextVersion을 등록했어요.',
      );
      go('F05');
      return true;
    }
    if (id == 'E05' || id == 'E06') {
      if (id == 'E05' && (label.contains('후보 A') || label == '세트 A 선택')) {
        if (!preview.selectProposalCandidate('A')) {
          _showProposalMessage('현재 주문에 등록된 후보 A 시안이 없어요.');
          return true;
        }
        if (label == '세트 A 선택') go('E07');
        return true;
      }
      if (id == 'E05' && (label.contains('후보 B') || label == '세트 B 선택')) {
        if (!preview.selectProposalCandidate('B')) {
          _showProposalMessage('현재 주문에 등록된 후보 B 시안이 없어요.');
          return true;
        }
        if (label == '세트 B 선택') go('E07');
        return true;
      }
      if (id == 'E06' && (label.contains('선택') || label.contains('확정'))) {
        if (!preview.selectProposalCandidate('DIY')) {
          _showProposalMessage('현재 주문에 등록된 DIY 시안이 없어요.');
          return true;
        }
        go('E07');
        return true;
      }
      if (label.contains('이 시안으로 확정') || label.contains('확정하기')) {
        if (!flow.proposalRegistered || flow.revisionRequested) {
          _showProposalMessage('판매자가 새 시안을 등록한 뒤 확정할 수 있어요.');
          return true;
        }
        go('E07');
        return true;
      }
      if (label.contains('수정 요청')) {
        go('E08');
        return true;
      }
      if (label.contains('이전 시안')) {
        historyIndex = 0;
        go('E09');
        return true;
      }
    }
    if (id == 'E07') {
      if (['취소', '닫기', '돌아가기', '아직 확정하지 않기'].contains(label)) {
        Navigator.of(context).maybePop();
        return true;
      }
      if (label.contains('확정') || label.contains('승인')) {
        if (!flow.proposalRegistered ||
            flow.revisionRequested ||
            flow.proposalVersion == 0) {
          _showProposalMessage('현재 등록된 시안만 확정할 수 있어요.');
          Navigator.of(context).maybePop();
          return true;
        }
        final approved = await preview.approveSelectedProposal();
        if (!mounted) return true;
        if (!approved) {
          _showProposalMessage('최신 시안 선택을 확인한 뒤 승인해주세요.');
          Navigator.of(context).maybePop();
          return true;
        }
        go('E10');
        return true;
      }
    }
    if (id == 'E08' &&
        (label.contains('요청 보내기') || label.contains('수정 요청 전송'))) {
      final text = revisionNote.text.trim();
      if (text.isEmpty) {
        _showProposalMessage('수정 요청 내용을 입력해주세요.');
        return true;
      }
      final requested = await preview.requestProposalRevision(text);
      if (!mounted) return true;
      if (!requested) {
        _showProposalMessage('최신 시안 선택을 확인한 뒤 수정 요청을 보내주세요.');
        return true;
      }
      _showProposalMessage('수정 요청을 주문 ${preview.selectedOrderId}에 저장했어요.');
      go('E04');
      return true;
    }
    if (id == 'E08' && ['취소', '돌아가기', '최신 시안으로 돌아가기'].contains(label)) {
      go(preview.selectedOrderProduct == '전체 DIY 맞춤 도장' ? 'E06' : 'E05');
      return true;
    }
    if (id == 'E09') {
      if (label.contains('다음 버전')) {
        setState(
          () => historyIndex = (historyIndex + 1)
              .clamp(0, _previousProposalSnapshots(flow).length - 1)
              .toInt(),
        );
        return true;
      }
      if (label.contains('최신 시안') || label.contains('돌아가기')) {
        go(preview.selectedOrderProduct == '전체 DIY 맞춤 도장' ? 'E06' : 'E05');
        return true;
      }
      // E09 history is intentionally read-only.
      if (label.contains('선택') ||
          label.contains('확정') ||
          label.contains('수정')) {
        _showProposalMessage('이전 버전은 읽기 전용이에요. 최신 시안 화면으로 돌아가주세요.');
        return true;
      }
    }
    return false;
  }

  Future<void> _pickProposalSample(String target) async {
    final choices = ['그림 샘플 01', '글씨 샘플 02', '몸체 샘플 03', '도장면 샘플 04'];
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                target == 'body'
                    ? 'DIY 몸체 샘플 선택'
                    : target == 'stamp'
                    ? '도장면 샘플 선택'
                    : '후보 $target 샘플 선택',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              for (final name in choices)
                ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      'assets/samples/acorn.jpg',
                      width: 44,
                      height: 44,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(name),
                  subtitle: const Text('시연용 샘플 · 주문별 시안 자료'),
                  onTap: () {
                    final flow = preview.selectedFlow;
                    preview.update(() {
                      if (target == 'body') {
                        flow.bodySample = name;
                      } else if (target == 'stamp') {
                        flow.stampSample = name;
                      } else if (target == 'B') {
                        flow.candidateBSample = name;
                      } else {
                        flow.candidateASample = name;
                      }
                    });
                    Navigator.pop(sheetContext);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showProposalMessage(String value) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
  }

  List<Map<String, Object>> _previousProposalSnapshots(PreviewOrderFlow flow) =>
      flow.proposalHistory
          .where(
            (snapshot) =>
                (snapshot['version'] as int? ?? 0) < flow.proposalVersion,
          )
          .toList();

  List<Widget> _buildProposalPanel() {
    final id = widget.id;
    final flow = preview.selectedFlow;
    final latest = flow.latestProposal;
    final registered = latest != null && flow.proposalRegistered;
    final children = <Widget>[];
    Widget sampleLine(String title, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(child: Text(title)),
          Flexible(
            child: Text(
              value.isEmpty ? '미선택' : value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
    Widget action(
      String label, {
      bool secondary = false,
      bool disabled = false,
    }) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: SizedBox(
        width: double.infinity,
        child: secondary
            ? OutlinedButton(
                onPressed: disabled ? null : () => act(label),
                child: Text(label),
              )
            : FilledButton(
                onPressed: disabled ? null : () => act(label),
                child: Text(label),
              ),
      ),
    );
    if (id == 'F03' || id == 'F04') {
      children.addAll([
        UiCard('주문별 시안 작성 · ${preview.selectedOrderId}', [
          UiBadge(
            flow.revisionRequested
                ? '수정 요청 반영 중'
                : '시안 v${flow.proposalVersion + 1} 작성 중',
          ),
          if (flow.revisionNote.isNotEmpty)
            UiNote('구매자 요청: ${flow.revisionNote}'),
          if (id == 'F03') ...[
            sampleLine('후보 A', flow.candidateASample),
            action('후보 A 샘플 선택', secondary: true),
            if (flow.hasCandidateB) ...[
              sampleLine('후보 B', flow.candidateBSample),
              action('후보 B 샘플 선택', secondary: true),
            ],
            action('후보 추가', secondary: true, disabled: flow.hasCandidateB),
          ] else ...[
            sampleLine('DIY 몸체', flow.bodySample),
            action('몸체 샘플 선택', secondary: true),
            sampleLine('도장면', flow.stampSample),
            action('도장면 샘플 선택', secondary: true),
          ],
          TextField(
            controller: proposalDescription,
            decoration: const InputDecoration(labelText: '시안 설명'),
            onChanged: (value) => flow.proposalDescription = value,
          ),
          const SizedBox(height: 8),
          action('시안 등록'),
        ]),
      ]);
    } else if (id == 'F05') {
      children.add(
        UiCard('시안 확인 대기 · ${preview.selectedOrderId}', [
          const UiBadge('구매자의 확인을 기다리고 있어요.'),
          UiRow('등록 버전', registered ? 'v${flow.proposalVersion}' : '등록 대기'),
          if (flow.proposalRegisteredAt != null)
            UiRow('등록 시각', _formatPreviewTime(flow.proposalRegisteredAt!)),
          action('수정 시안 새로 올리기', secondary: true),
        ]),
      );
    } else if (id == 'E05' || id == 'E06') {
      children.add(
        UiCard('주문별 시안 선택 · ${preview.selectedOrderId}', [
          if (!registered)
            const UiNote('새로 등록된 시안이 없습니다. 판매자가 시안을 등록할 때까지 기다려주세요.'),
          if (registered) ...[
            UiBadge('시안 v${flow.proposalVersion}'),
            if (id == 'E05') ...[
              sampleLine('후보 A', latest['candidateASample'] as String? ?? ''),
              action(
                '후보 A 선택${flow.selectedCandidate == 'A' ? ' · 선택됨' : ''}',
                secondary: true,
              ),
              if (latest['hasCandidateB'] == true) ...[
                sampleLine('후보 B', latest['candidateBSample'] as String? ?? ''),
                action(
                  '후보 B 선택${flow.selectedCandidate == 'B' ? ' · 선택됨' : ''}',
                  secondary: true,
                ),
              ],
            ] else ...[
              sampleLine('DIY 몸체', latest['bodySample'] as String? ?? ''),
              sampleLine('도장면', latest['stampSample'] as String? ?? ''),
            ],
            if ((latest['description'] as String? ?? '').isNotEmpty)
              UiNote(latest['description'] as String),
            action(
              id == 'E06' ? '이 세트로 확정' : '이 시안으로 확정',
              disabled: !registered || flow.revisionRequested,
            ),
            action('수정 요청', secondary: true),
            if (flow.proposalHistory.any(
              (item) => (item['version'] as int? ?? 0) < flow.proposalVersion,
            ))
              action('이전 시안 보기', secondary: true),
          ],
        ]),
      );
    } else if (id == 'E07') {
      children.add(
        UiCard('시안 확정 확인 · ${preview.selectedOrderId}', [
          UiNote(
            !registered
                ? '확정할 수 있는 최신 시안이 없습니다.'
                : preview.selectedOrderProduct == '전체 DIY 맞춤 도장'
                ? '몸체와 도장면 세트 · 시안 v${flow.proposalVersion}을 확정할까요?'
                : '선택한 후보 ${flow.selectedCandidate} · 시안 v${flow.proposalVersion}을 확정할까요?',
          ),
          if (registered && preview.selectedOrderProduct == '전체 DIY 맞춤 도장') ...[
            sampleLine('DIY 몸체', latest['bodySample'] as String? ?? ''),
            sampleLine('도장면', latest['stampSample'] as String? ?? ''),
          ],
          if (flow.revisionRequested)
            const UiNote('수정 요청이 접수되어 기존 시안은 확정할 수 없습니다.'),
          action('확정하기', disabled: !registered || flow.revisionRequested),
          action('취소', secondary: true),
        ]),
      );
    } else if (id == 'E08') {
      children.add(
        UiCard('시안 수정 요청 · ${preview.selectedOrderId}', [
          if (flow.revisionNote.isNotEmpty)
            UiNote('이전 요청: ${flow.revisionNote}'),
          TextField(
            controller: revisionNote,
            minLines: 3,
            maxLines: 6,
            decoration: const InputDecoration(
              labelText: '수정 요청 내용',
              hintText: '수정이 필요한 부분을 적어주세요.',
            ),
          ),
          action('수정 요청 보내기'),
          action('취소', secondary: true),
        ]),
      );
    } else if (id == 'E09') {
      final snapshots = _previousProposalSnapshots(flow);
      if (snapshots.isEmpty) {
        children.add(
          UiCard('이전 시안', [
            const UiNote('열람할 이전 버전이 없습니다.'),
            action('최신 시안으로 돌아가기'),
          ]),
        );
      } else {
        historyIndex = historyIndex.clamp(0, snapshots.length - 1).toInt();
        final snapshot = snapshots[historyIndex];
        children.add(
          UiCard('이전 시안 · ${preview.selectedOrderId}', [
            const UiBadge('읽기 전용'),
            UiRow('버전', 'v${snapshot['version']}'),
            if (preview.selectedOrderProduct != '전체 DIY 맞춤 도장') ...[
              sampleLine('후보 A', snapshot['candidateASample'] as String? ?? ''),
              if (snapshot['hasCandidateB'] == true)
                sampleLine(
                  '후보 B',
                  snapshot['candidateBSample'] as String? ?? '',
                ),
            ] else ...[
              sampleLine('DIY 몸체', snapshot['bodySample'] as String? ?? ''),
              sampleLine('도장면', snapshot['stampSample'] as String? ?? ''),
            ],
            if ((snapshot['description'] as String? ?? '').isNotEmpty)
              UiNote(snapshot['description'] as String),
            if ((snapshot['revisionNote'] as String? ?? '').isNotEmpty)
              UiNote(
                '구매자 수정 요청 (${_formatPreviewTime(snapshot['revisionRequestedAt'] as DateTime)}): ${snapshot['revisionNote']}',
              ),
            Text(
              '버전 ${historyIndex + 1} / ${snapshots.length}',
              textAlign: TextAlign.center,
            ),
            action(
              '다음 버전 보기',
              secondary: true,
              disabled: historyIndex >= snapshots.length - 1,
            ),
            action('최신 시안으로 돌아가기'),
          ]),
        );
      }
    } else if (id == 'E10' || id == 'F06') {
      children.add(
        UiCard('확정된 시안 · ${preview.selectedOrderId}', [
          if (flow.proposalApproved) ...[
            const UiBadge('구매자 확정'),
            if (preview.selectedOrderProduct == '전체 DIY 맞춤 도장') ...[
              UiRow('확정 세트', '몸체 · 도장면'),
              sampleLine(
                'DIY 몸체',
                flow.approvedProposal?['bodySample'] as String? ?? '',
              ),
              sampleLine(
                '도장면',
                flow.approvedProposal?['stampSample'] as String? ?? '',
              ),
              UiRow('확정 버전', 'v${flow.approvedVersion}'),
            ] else
              UiRow(
                '확정 버전',
                'v${flow.approvedVersion} · 후보 ${flow.approvedCandidate}',
              ),
            if (flow.approvedAt != null)
              UiRow('확정 시각', _formatPreviewTime(flow.approvedAt!)),
          ] else
            const UiNote('확정된 시안이 없습니다.'),
        ]),
      );
    }
    return children;
  }

  // 주문별 제작 진행 및 완성품 정보를 화면에 표시합니다.
  List<Widget> _buildFinishedProductPanel() {
    final id = widget.id;
    final flow = preview.selectedFlow;
    final latest = flow.latestFinishedProduct;

    final isGeneral = preview.selectedOrderProduct == '일반 도장';

    final canProduce = isGeneral
        ? flow.generalProductionStarted
        : flow.proposalApproved;

    // 현재 확인 및 확정할 수 있는 완성품인지 검사합니다.
    final canApprove =
        flow.finishedProductUploaded &&
        latest != null &&
        !flow.finishedProductRevisionRequested &&
        !flow.finishedProductApproved;

    final children = <Widget>[];

    // 완성품 관련 버튼을 생성합니다.
    Widget action(
      String label, {
      bool secondary = false,
      bool disabled = false,
    }) {
      return UiButton(label, secondary: secondary, disabled: disabled);
    }

    // 주문에 저장한 일반 도장 옵션을 E17과 F06에서 동일하게 표시합니다.
    String generalSnapshotValue(String? value) =>
        value == null || value.isEmpty ? '미확인 · 기존 예시 주문' : value;

    // 완성품 샘플 이미지를 표시합니다.
    Widget sampleImage(String sampleName) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/samples/acorn.jpg',
              height: 160,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 8),
          Text(sampleName, textAlign: TextAlign.center),
          const SizedBox(height: 8),
        ],
      );
    }

    // 등록 당시의 완성품 정보를 표시합니다.
    List<Widget> snapshotContent(Map<String, Object> snapshot) {
      final sample = snapshot['sample'] as String? ?? '';

      final description = snapshot['description'] as String? ?? '';

      final registeredAt = snapshot['registeredAt'] as DateTime?;

      return [
        UiRow('버전', 'v${snapshot['version']}'),

        if (sample.isNotEmpty) sampleImage(sample),

        UiRow('샘플 자료', sample),

        UiNote(description.isEmpty ? '등록된 설명이 없습니다.' : description),

        if (registeredAt != null)
          UiRow('등록 시각', _formatPreviewTime(registeredAt)),
      ];
    }

    // E10: 구매자 제작 진행 화면
    // F06: 판매자 제작 관리 화면
    if (id == 'E10' || id == 'F06' || id == 'E17') {
      children.add(
        UiCard(
          id == 'E17'
              ? '일반 도장 소통방 · ${preview.selectedOrderId}'
              : '제작 진행 · ${preview.selectedOrderId}',
          [
            UiRow('주문 상품', preview.selectedOrderProduct),

            UiBadge(preview.selectedOrderStatus),

            if (isGeneral) ...[
              UiRow('선택 디자인', generalSnapshotValue(flow.generalDesignAtOrder)),
              UiRow('잉크 옵션', generalSnapshotValue(flow.generalInkAtOrder)),
            ],

            // 일반 도장은 시안 확정 과정이 없습니다.
            if (isGeneral)
              const UiNote('일반 도장은 별도의 시안 확정 없이 제작합니다.')
            else if (flow.proposalApproved) ...[
              const UiBadge('구매자 시안 확정'),

              UiRow('확정 버전', 'v${flow.approvedVersion}'),

              // 전체 DIY 맞춤 도장의 확정 자료
              if (preview.selectedOrderProduct == '전체 DIY 맞춤 도장') ...[
                UiRow(
                  'DIY 몸체',
                  flow.approvedProposal?['bodySample'] as String? ?? '',
                ),
                UiRow(
                  '도장면',
                  flow.approvedProposal?['stampSample'] as String? ?? '',
                ),
              ] else ...[
                // 그림 맞춤 도장의 확정 후보
                UiRow('확정 후보', flow.approvedCandidate),

                UiRow(
                  '확정 샘플',
                  flow.approvedProposal?[flow.approvedCandidate == 'B'
                              ? 'candidateBSample'
                              : 'candidateASample']
                          as String? ??
                      '',
                ),
              ],

              if (flow.approvedAt != null)
                UiRow('확정 시각', _formatPreviewTime(flow.approvedAt!)),
            ] else
              const UiNote('아직 확정된 시안이 없습니다.'),

            if (id == 'E10') ...[
              const UiNote(
                '공방에서 제작을 진행하고 있어요. '
                '완성품이 등록되면 확인할 수 있습니다.',
              ),

              action('질문하기', secondary: true),
            ],

            if (id == 'E17') ...[
              const UiNote('준비된 디자인으로 제작해요. 자료 접수와 시안 확정 단계가 없어요.'),
              const UiBubble(
                '안녕하세요, 도토리 공방입니다.\n'
                '주문에 관해 편하게 말씀해주세요. 공방 · 14:20',
                mine: false,
              ),
            ],

            if (id == 'F06') ...[
              if (isGeneral && !flow.generalProductionStarted) action('제작 시작'),

              if (isGeneral && flow.generalProductionStarted)
                const UiBadge('제작 시작됨'),

              const UiNote('제작이 완료되면 구매자가 확인할 완성품 자료를 등록해주세요.'),

              action(
                '완성품 등록',
                disabled:
                    !canProduce ||
                    flow.finishedProductApproved ||
                    flow.finishedProductUploaded,
              ),
            ],
          ],
        ),
      );
    }
    // F07: 판매자 완성품 및 수정본 등록 화면
    else if (id == 'F07') {
      children.add(
        UiCard('완성품 등록 · ${preview.selectedOrderId}', [
          UiRow('주문 상품', preview.selectedOrderProduct),

          UiRow('등록 예정 버전', 'v${flow.finishedProductVersion + 1}'),

          if (flow.finishedProductRevisionRequested)
            const UiBadge('수정 요청 반영 중'),

          if (flow.finishedProductRevisionRequested &&
              flow.finishedProductRevisionNote.isNotEmpty)
            UiNote(
              '구매자 요청: '
              '${flow.finishedProductRevisionNote}',
            ),

          if (flow.finishedProductSample.isNotEmpty)
            sampleImage(flow.finishedProductSample),

          UiRow(
            '선택한 샘플',
            flow.finishedProductSample.isEmpty
                ? '미선택'
                : flow.finishedProductSample,
          ),

          action(
            '완성품 샘플 선택',
            secondary: true,
            disabled: !canProduce || flow.finishedProductApproved,
          ),

          // 작성 중인 설명을 주문별로 저장합니다.
          TextFormField(
            key: ValueKey(
              'finished-description-'
              '${preview.selectedOrderId}',
            ),
            initialValue: flow.finishedProductDescription,
            minLines: 3,
            maxLines: 5,
            enabled: canProduce && !flow.finishedProductApproved,
            decoration: const InputDecoration(
              labelText: '완성품 설명',
              hintText: '완성품에 대한 설명을 입력해주세요.',
            ),
            onChanged: (value) {
              flow.finishedProductDescription = value;
            },
          ),

          const SizedBox(height: 12),

          const UiNote('완성품 샘플을 선택한 후 등록해주세요.'),

          action(
            flow.finishedProductVersion > 0 ? '완성품 수정본 등록' : '완성품 등록',
            disabled:
                !canProduce ||
                flow.finishedProductApproved ||
                flow.finishedProductSample.isEmpty,
          ),
        ]),
      );

      // 작성 중인 수정본과 기존 등록본을 구분합니다.
      if (latest != null) {
        children.add(
          UiCard('기존 등록 완성품', [
            const UiBadge('등록된 자료 · 읽기 전용'),
            ...snapshotContent(latest),
          ]),
        );
      }
    }
    // E11: 구매자 완성품 확인 화면
    // F08: 판매자 완성품 등록 완료 화면
    else if (id == 'E11' || id == 'F08') {
      children.add(
        UiCard('완성품 확인 · ${preview.selectedOrderId}', [
          UiRow('주문 상품', preview.selectedOrderProduct),

          UiBadge(preview.selectedOrderStatus),

          if (latest == null) const UiNote('아직 등록된 완성품이 없습니다.'),

          if (latest != null) ...[
            UiBadge(
              flow.finishedProductApproved
                  ? '확정된 완성품'
                  : flow.finishedProductRevisionRequested
                  ? '수정 요청된 완성품'
                  : '최신 완성품',
            ),

            ...snapshotContent(latest),
          ],

          if (flow.finishedProductRevisionRequested)
            UiNote(
              '수정 요청: '
              '${flow.finishedProductRevisionNote}',
            ),

          // 구매자 전용 버튼
          if (id == 'E11') ...[
            if (flow.finishedProductRevisionRequested)
              const UiNote(
                '판매자가 수정본을 등록할 때까지 '
                '기다려주세요.',
              ),

            action('완성품 확정', disabled: !canApprove),

            action('완성품 수정 요청', secondary: true, disabled: !canApprove),

            action('질문하기', secondary: true),
          ],

          // 판매자 전용 버튼
          if (id == 'F08') ...[
            UiNote(
              flow.finishedProductApproved
                  ? '구매자가 완성품을 확정했어요.'
                  : flow.finishedProductRevisionRequested
                  ? '구매자의 수정 요청을 확인해주세요.'
                  : '구매자의 완성품 확인을 기다리고 있어요.',
            ),

            action(
              '완성품 수정본 등록',
              secondary: true,
              disabled: !canProduce || flow.finishedProductApproved,
            ),
          ],
        ]),
      );

      // 이전 완성품 버전은 읽기 전용으로 표시합니다.
      for (final snapshot in flow.finishedProductHistory.reversed) {
        if (snapshot['version'] == flow.finishedProductVersion) {
          continue;
        }

        children.add(
          UiCard('이전 완성품 · v${snapshot['version']}', [
            const UiBadge('읽기 전용'),
            ...snapshotContent(snapshot),
          ]),
        );
      }
    }
    // E12: 구매자 완성품 최종 확정 화면
    else if (id == 'E12') {
      children.add(
        UiCard('완성품 확정 · ${preview.selectedOrderId}', [
          if (latest != null) ...snapshotContent(latest),

          if (canApprove)
            const UiNote(
              '이 완성품으로 확정할까요? '
              '확정 후에는 발송 대기 상태로 변경됩니다.',
            )
          else
            const UiNote('현재 확정할 수 있는 완성품이 없습니다.'),

          action('완성품 확정', disabled: !canApprove),

          action('다시 살펴보기', secondary: true),
        ]),
      );
    }
    // E13: 구매자 발송 대기 화면
    else if (id == 'E13') {
      final approved = flow.approvedFinishedProduct;

      children.add(
        UiCard('발송 대기 · ${preview.selectedOrderId}', [
          UiRow('주문 상품', preview.selectedOrderProduct),

          UiBadge(preview.selectedOrderStatus),

          if (flow.finishedProductApproved && approved != null) ...[
            const UiBadge('완성품 확정 완료'),

            ...snapshotContent(approved),

            if (flow.finishedProductApprovedAt != null)
              UiRow(
                '확정 시각',
                _formatPreviewTime(flow.finishedProductApprovedAt!),
              ),

            const UiNote('공방에서 발송을 준비하고 있어요.'),
          ] else
            const UiNote('아직 완성품이 확정되지 않았습니다.'),
        ]),
      );
    }

    return children;
  }

  // 배송 화면의 상태와 시각을 선택된 주문의 임시 정보에서 표시합니다.
  List<Widget> _buildDeliveryPanel() {
    final id = widget.id;
    final orderId = preview.selectedOrderId;
    final flow = preview.selectedFlow;
    final approved = flow.approvedFinishedProduct;
    final children = <Widget>[];

    Widget action(
      String label, {
      bool secondary = false,
      bool disabled = false,
    }) => UiButton(label, secondary: secondary, disabled: disabled);

    if (id == 'F09') {
      final canShip =
          preview.role == '판매자' &&
          flow.finishedProductApproved &&
          approved != null &&
          !flow.shipped &&
          !flow.received;
      final order = preview.orderDataFor(orderId);
      final recipient = order?['recipientName'] as String? ?? '';
      final phone = order?['recipientPhone'] as String? ?? '';
      final address = order?['shippingAddress'] as String? ?? '';
      final addressDetail = order?['shippingAddressDetail'] as String? ?? '';
      final deliveryRequest = order?['deliveryRequest'] as String? ?? '';
      final hasDeliveryInfo =
          order != null &&
          [
            recipient,
            phone,
            address,
            addressDetail,
            deliveryRequest,
          ].any((value) => value.trim().isNotEmpty);
      final deliveryInfo = <Widget>[];
      if (order == null) {
        deliveryInfo.add(const UiNote('선택한 주문 정보를 찾을 수 없어요.'));
      } else if (!hasDeliveryInfo) {
        deliveryInfo.add(const UiNote('배송 정보가 등록되지 않은 기존 주문입니다.'));
      } else {
        deliveryInfo.addAll([
          UiRow('받는 사람', recipient.isEmpty ? '미등록' : recipient),
          UiRow('연락처', phone.isEmpty ? '미등록' : phone),
          UiRow('주소', address.isEmpty ? '미등록' : address),
          UiRow('상세 주소', addressDetail.isEmpty ? '미등록' : addressDetail),
          UiRow('배송 요청사항', deliveryRequest.isEmpty ? '없음' : deliveryRequest),
        ]);
      }
      children.add(
        UiCard('발송 준비 · $orderId', [
          UiRow('주문 상품', preview.selectedOrderProduct),
          UiBadge(preview.statusForOrder(orderId)),
          ...deliveryInfo,
          if (approved != null) ...[
            UiRow('확정 완성품', 'v${approved['version']}'),
            if (flow.finishedProductApprovedAt != null)
              UiRow(
                '확정 시각',
                _formatPreviewTime(flow.finishedProductApprovedAt!),
              ),
          ],
          if (preview.role == '판매자' && canShip)
            action('발송하기')
          else
            UiNote(
              preview.role == '판매자'
                  ? '구매자가 최신 완성품을 확정한 뒤 발송할 수 있어요.'
                  : '판매자 계정으로 전환하면 발송 처리를 할 수 있어요.',
            ),
        ]),
      );
    } else if (id == 'F10') {
      final pendingMatches =
          preview.role == '판매자' &&
          preview.pendingDeliveryModalId == 'F10' &&
          preview.pendingDeliveryOrderId == orderId &&
          flow.finishedProductApproved &&
          approved != null &&
          !flow.shipped &&
          !flow.received;
      children.add(
        UiCard('발송 최종 확인 · $orderId', [
          UiRow('주문 상품', preview.selectedOrderProduct),
          if (approved != null) UiRow('확정 완성품', 'v${approved['version']}'),
          const UiNote('발송 완료로 처리하면 구매자 화면에 배송 중으로 표시돼요.'),
          action('발송 완료로 처리', disabled: !pendingMatches),
          action('돌아가기', secondary: true),
        ]),
      );
    } else if (id == 'F11') {
      children.add(
        UiCard('판매자 배송 현황 · $orderId', [
          UiRow('주문 상품', preview.selectedOrderProduct),
          UiBadge(preview.statusForOrder(orderId)),
          if (flow.shippedAt != null)
            UiRow('발송 시각', _formatPreviewTime(flow.shippedAt!)),
          if (flow.received && flow.receivedAt != null) ...[
            const UiBadge('구매자 수령 확인 완료'),
            UiRow('수령 확인 시각', _formatPreviewTime(flow.receivedAt!)),
          ] else
            const UiNote('도착 상태는 구매자가 수령 확인을 마친 뒤 변경돼요.'),
        ]),
      );
    } else if (id == 'E14') {
      final canReceive =
          preview.role == '구매자' &&
          flow.shipped &&
          flow.shippedAt != null &&
          !flow.received;
      children.add(
        UiCard('배송 진행 · $orderId', [
          UiRow('주문 상품', preview.selectedOrderProduct),
          UiBadge(preview.statusForOrder(orderId)),
          if (flow.shippedAt != null)
            UiRow('발송 시각', _formatPreviewTime(flow.shippedAt!)),
          const UiNote('실제 택배 조회는 연결하지 않아요. 수령한 뒤 도착 확인을 눌러주세요.'),
          if (preview.role == '구매자' && canReceive)
            action('도착 확인')
          else
            UiNote(
              preview.role == '구매자'
                  ? '아직 판매자가 발송하지 않았어요.'
                  : '구매자 계정으로 전환하면 도착 확인을 할 수 있어요.',
            ),
        ]),
      );
    } else if (id == 'E15') {
      final pendingMatches =
          preview.role == '구매자' &&
          preview.pendingDeliveryModalId == 'E15' &&
          preview.pendingDeliveryOrderId == orderId &&
          flow.shipped &&
          flow.shippedAt != null &&
          !flow.received;
      children.add(
        UiCard('도착 최종 확인 · $orderId', [
          if (flow.shippedAt != null)
            UiRow('발송 시각', _formatPreviewTime(flow.shippedAt!)),
          const UiNote('상품을 실제로 받으셨나요? 확인 후 주문이 완료 상태가 됩니다.'),
          action('네, 받았어요', disabled: !pendingMatches),
          action('아직 받지 못했어요', secondary: true),
        ]),
      );
    } else if (id == 'E16') {
      children.add(
        UiCard('주문 완료 · $orderId', [
          UiRow('주문 상품', preview.selectedOrderProduct),
          const UiBadge('주문 완료'),
          if (flow.shippedAt != null)
            UiRow('발송 시각', _formatPreviewTime(flow.shippedAt!)),
          if (flow.receivedAt != null)
            UiRow('수령 확인 시각', _formatPreviewTime(flow.receivedAt!)),
          const UiNote('수령 확인이 완료됐어요. 대화와 제작 기록은 계속 확인할 수 있습니다.'),
        ]),
      );
    }

    return children;
  }

  Widget? _buildBottomNavigation() {
    if (!['A04', 'B01', 'B02', 'D01', 'F01'].contains(widget.id)) {
      return null;
    }

    final isSeller = preview.role == '판매자';
    final destinations = isSeller
        ? const [
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              label: '주문 관리',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              label: '마이',
            ),
          ]
        : const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: '홈'),
            NavigationDestination(
              icon: Icon(Icons.storefront_outlined),
              label: '상품',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              label: '내 주문',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              label: '마이',
            ),
          ];
    final selectedIndex = isSeller
        ? (widget.id == 'A04' ? 1 : 0)
        : widget.id == 'B02'
        ? 1
        : ['D01', 'F01'].contains(widget.id)
        ? 2
        : widget.id == 'A04'
        ? 3
        : 0;

    return NavigationBar(
      selectedIndex: selectedIndex,
      backgroundColor: ivory,
      onDestinationSelected: (index) {
        if (isSeller) {
          go(index == 0 ? 'F01' : 'A04');
        } else {
          go(['B01', 'B02', 'D01', 'A04'][index]);
        }
      },
      destinations: destinations,
    );
  }

  Widget _composer() => SafeArea(
    top: false,
    child: Container(
      decoration: const BoxDecoration(
        color: ivory,
        border: Border(top: BorderSide(color: line)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          IconButton(
            tooltip: '샘플 첨부',
            icon: const Icon(Icons.add),
            onPressed: () => act('내장 샘플 선택'),
          ),
          Expanded(
            child: TextField(
              controller: message,
              focusNode: focus,
              minLines: 1,
              maxLines: 4,
              decoration: const InputDecoration(hintText: '메시지를 입력하세요'),
            ),
          ),
          IconButton(
            tooltip: '메시지 전송',
            icon: const Icon(Icons.send_outlined),
            onPressed: () async {
              final text = message.text.trim();
              if (text.isEmpty) return;
              final sent = await preview.sendMessage(text);
              if (!sent || !mounted) return;
              message.clear();
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (scroll.hasClients) {
                  scroll.animateTo(
                    scroll.position.maxScrollExtent,
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOut,
                  );
                }
              });
            },
          ),
        ],
      ),
    ),
  );
}

// Assigned by the registry, avoiding a circular dependency between widgets and screens.
Widget Function(String id)? screenFactory;
// Main assigns its complete route map here so modal navigation uses the same
// app-level screen builders as named routes.
Map<String, WidgetBuilder>? appScreenBuilders;

Future<void> openUiModal(BuildContext context, String id, bool dialog) async {
  final builder = appScreenBuilders?[id];
  final content = builder != null ? builder(context) : screenFactory?.call(id);
  if (content == null) {
    throw StateError('No screen builder registered for $id');
  }
  if (dialog) {
    await showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        child: SizedBox(
          width: 440,
          height: MediaQuery.of(context).size.height * .78,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: content,
          ),
        ),
      ),
    );
  } else {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => SizedBox(
        height: MediaQuery.of(context).size.height * .82,
        child: content,
      ),
    );
  }
}

class UiScope extends InheritedWidget {
  final UiPageState state;
  const UiScope({super.key, required this.state, required super.child});
  static UiPageState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<UiScope>()!.state;
  @override
  bool updateShouldNotify(UiScope oldWidget) => true;
}

class UiStack extends StatelessWidget {
  final List<Widget> children;
  const UiStack(this.children, {super.key});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    children: children,
  );
}

class UiText extends StatelessWidget {
  final String text;
  final int level;
  const UiText(this.text, {super.key, this.level = 0});
  @override
  Widget build(BuildContext context) {
    var shown = text;
    final scope = context.dependOnInheritedWidgetOfExactType<UiScope>();
    if (scope?.state.widget.id == 'A04' && text == '구매자 체험 중') {
      shown = preview.role == '판매자' ? '판매자 체험 중' : '구매자 체험 중';
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        shown,
        style: TextStyle(
          fontSize: level == 2
              ? 23
              : level == 3
              ? 16
              : level == -1
              ? 11
              : 14,
          fontWeight: level > 0 ? FontWeight.w700 : FontWeight.normal,
          color: level == -1 ? const Color(0xFF87796B) : brown,
          height: 1.65,
        ),
      ),
    );
  }
}

class UiBrand extends StatelessWidget {
  final bool small;
  const UiBrand({super.key, this.small = false});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Center(
      child: Image.asset(
        'assets/brand/logo.jpg',
        width: small ? 180 : 238,
        fit: BoxFit.contain,
      ),
    ),
  );
}

class UiWorkshop extends StatelessWidget {
  const UiWorkshop({super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(
        'assets/brand/workshop.jpg',
        height: 136,
        width: double.infinity,
        fit: BoxFit.cover,
        alignment: const Alignment(0, -.15),
      ),
    ),
  );
}

class UiNote extends StatelessWidget {
  final String text;

  const UiNote(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<UiScope>();

    String shown = text;

    // 일반 도장은 별도의 맞춤 자료 등록이 필요하지 않습니다.
    if (scope?.state.widget.id == 'C06' &&
        preview.product == '일반 도장' &&
        text == '소통방에서 샘플 자료와 설명을 올려주세요.') {
      shown = '공방에서 제작을 시작할 때까지 기다려주세요.';
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: soft,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        shown,
        style: const TextStyle(
          fontSize: 12,
          height: 1.8,
          color: Color(0xFF596038),
        ),
      ),
    );
  }
}

class UiCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const UiCard(this.title, this.children, {super.key});
  @override
  Widget build(BuildContext context) {
    final state = UiScope.of(context);
    final clickableProduct = ['B01', 'B02'].contains(state.widget.id);
    final orderList = ['D01', 'F01'].contains(state.widget.id);
    String? orderId;
    if (orderList) {
      for (final item in children) {
        if (item is UiRow && item.label.replaceAll(' ', '').contains('주문번호')) {
          orderId = item.value;
          break;
        }
      }
    }
    final orderData = orderId == null ? null : preview.orderFor(orderId);
    final selectedOrderData = preview.orderFor(preview.selectedOrderId);
    final orderProduct = orderData?['product'] as String?;
    final flow = preview.selectedFlow;
    final child = Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDF8),
        border: Border.all(color: line),
        borderRadius: BorderRadius.circular(13),
      ),
      child: UiStack([
        if (title.isNotEmpty)
          UiText(
            ['E03', 'E04'].contains(state.widget.id) && flow.sample.isNotEmpty
                ? flow.sample
                : orderList && orderProduct != null
                ? orderProduct
                : state.widget.id == 'D02' && title == '그림 맞춤 도장'
                ? preview.selectedOrderProduct
                : state.widget.id == 'C06' && title == '그림 맞춤 도장'
                ? preview.product
                : state.widget.id == 'A04' && title == '테스트 구매자'
                ? (preview.role == '판매자' ? '테스트 판매자' : '테스트 구매자')
                : state.widget.id == 'A05' && title == '판매자로 전환할까요?'
                ? '${preview.role == '판매자' ? '구매자' : '판매자'}로 전환할까요?'
                : title,
            level: 3,
          ),
        if (orderList && orderId == 'DT-001') const UiBadge('새 메시지 1'),
        if (['E03', 'E04', 'F02'].contains(state.widget.id) &&
            flow.sample.isNotEmpty &&
            children.whereType<UiArt>().isEmpty)
          UiArt(flow.sample),
        if (['E03', 'E04'].contains(state.widget.id) &&
            children.whereType<UiText>().isEmpty)
          UiText(flow.description),
        ...children.map((item) {
          // 구매자 상세와 판매자 발송 화면에 선택 주문의 저장된 배송 정보를 표시합니다.
          if ((state.widget.id == 'D02' && title == '배송 정보' ||
                  state.widget.id == 'F09' && title == '발송 준비') &&
              item is UiText) {
            final recipient =
                selectedOrderData['recipientName'] as String? ?? '';
            final phone = selectedOrderData['recipientPhone'] as String? ?? '';
            final address =
                selectedOrderData['shippingAddress'] as String? ?? '';
            final detail =
                selectedOrderData['shippingAddressDetail'] as String? ?? '';
            final request =
                selectedOrderData['deliveryRequest'] as String? ?? '';
            if ([
              recipient,
              phone,
              address,
              detail,
              request,
            ].any((value) => value.isNotEmpty)) {
              final lines = <String>[];
              final recipientLine = [
                recipient,
                phone,
              ].where((value) => value.isNotEmpty).join(' · ');
              final addressLine = [
                address,
                detail,
              ].where((value) => value.isNotEmpty).join(' ');
              if (recipientLine.isNotEmpty) lines.add(recipientLine);
              if (addressLine.isNotEmpty) lines.add(addressLine);
              if (request.isNotEmpty) lines.add('배송 요청사항: $request');
              return UiText(lines.join('\n'), level: item.level, key: item.key);
            }
          }
          if (state.widget.id == 'F09' &&
              title == '발송 준비' &&
              item is UiRow &&
              item.label == '받는 사람') {
            final recipient =
                selectedOrderData['recipientName'] as String? ?? '';
            if (recipient.isNotEmpty) {
              return UiRow(item.label, recipient, key: item.key);
            }
          }
          if (['E03', 'E04', 'F02'].contains(state.widget.id) &&
              item is UiArt &&
              flow.sample.isNotEmpty) {
            return UiArt(flow.sample, body: item.body, key: item.key);
          }
          if (['E03', 'E04', 'F02'].contains(state.widget.id) &&
              item is UiText &&
              (state.widget.id == 'F02' || item.text.contains('도토리'))) {
            return UiText(flow.description, level: item.level, key: item.key);
          }
          if (['E03', 'E04', 'F02'].contains(state.widget.id) &&
              item is UiRow &&
              item.label == '등록 시각' &&
              flow.registeredAt != null) {
            return UiRow(
              item.label,
              _formatPreviewTime(flow.registeredAt!),
              key: item.key,
            );
          }
          if (state.widget.id == 'E04' &&
              item is UiRow &&
              item.label.contains('샘플') &&
              flow.sample.isNotEmpty) {
            return UiRow(flow.sample, item.value, key: item.key);
          }
          if (state.widget.id == 'D02' && item is UiRow) {
            final orderId = preview.selectedOrderId;
            if (item.label == '\uC8FC\uBB38\uC77C' &&
                orderId.startsWith('MOCK-')) {
              return UiRow(
                item.label,
                _formatOrderDate(preview.orderDateFor(orderId)),
                key: item.key,
              );
            }
            if (title == '\uC8FC\uBB38 \uAE30\uB85D' &&
                item.label == '\uBAA8\uC758 \uACB0\uC81C \uC644\uB8CC' &&
                orderId.startsWith('MOCK-')) {
              return UiRow(
                item.label,
                _formatPreviewTime(preview.orderDateFor(orderId)),
                key: item.key,
              );
            }
            if (title == '\uC8FC\uBB38 \uAE30\uB85D' &&
                item.label == '\uC790\uB8CC \uC811\uC218' &&
                flow.registeredAt != null) {
              return UiRow(
                item.label,
                _formatPreviewTime(flow.registeredAt!),
                key: item.key,
              );
            }
          }
          // 주문 상세 화면의 주문 상태를 표시합니다.
          if (state.widget.id == 'D02' &&
              title == '그림 맞춤 도장' &&
              item is UiBadge) {
            return UiBadge(preview.selectedOrderStatus);
          }

          // 구매자와 판매자의 주문 목록 상태를 통일합니다.
          if (orderList && item is UiBadge && orderData != null) {
            return UiBadge(preview.statusForOrder(orderId!));
          }

          // 일반 도장의 주문 기록을 표시합니다.
          if (state.widget.id == 'D02' &&
              title == '주문 기록' &&
              preview.selectedOrderProduct == '일반 도장' &&
              item is UiRow &&
              item.label == '자료 접수') {
            return UiRow('제작 대기', item.value);
          }

          if (orderList && item is UiRow && orderData != null) {
            final normalizedLabel = item.label.replaceAll(' ', '');
            String? value;
            if (normalizedLabel.contains('주문번호')) {
              value = orderData['id'] as String;
            } else if (item.label.contains('상품') || item.label == '주문 내용') {
              value = orderData['product'] as String;
            } else if (item.label.contains('상태') || item.label == '주문 기록') {
              value = item.label == '주문 기록'
                  ? '${orderData['id']} · ${orderData['status']}'
                  : orderData['status'] as String;
            } else if (item.label.contains('금액') ||
                item.label.contains('가격') ||
                ['합계', '총액', '배송비 포함'].contains(item.label)) {
              value = won(orderData['total'] as int);
            }
            if (value != null) return UiRow(item.label, value, key: item.key);
          }
          if (orderList && item is UiButton && orderId != null) {
            return UiButton(
              item.label,
              key: item.key,
              secondary: item.secondary,
              disabled: item.disabled,
              onPressed: () => state.openOrder(orderId!),
            );
          }
          if (state.widget.id == 'F02' &&
              item is UiButton &&
              item.label == '작업 시작') {
            final canHandleProductionIssue =
                preview.role == '판매자' &&
                preview.canManageProductionIssue(preview.selectedOrderId);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                UiButton(
                  item.label,
                  key: item.key,
                  secondary: item.secondary,
                  disabled:
                      !flow.registered || flow.started || flow.mockCanceled,
                  onPressed: item.onPressed,
                ),
                UiButton(
                  '제작 불가 및 대안 제시',
                  secondary: true,
                  disabled: !canHandleProductionIssue,
                  onPressed: () => state.act('제작 불가 및 대안 제시'),
                ),
              ],
            );
          }
          return item;
        }),

        // 주문 정보 및 모의 결제 화면에 상품별 선택 옵션을 표시합니다.
        if (['C01', 'C03'].contains(state.widget.id) &&
            ['주문 상품', '주문 내용'].contains(title)) ...[
          if (preview.product == '일반 도장') UiRow('디자인', preview.design),

          if (preview.product == '전체 DIY 맞춤 도장') UiRow('도안 준비 상태', preview.diy),
        ],
      ]),
    );
    if (!clickableProduct) return child;
    final target = title.startsWith('일반')
        ? 'B03'
        : title.startsWith('그림')
        ? 'B04'
        : title.startsWith('전체 DIY')
        ? 'B05'
        : null;
    return target == null
        ? child
        : InkWell(onTap: () => state.go(target), child: child);
  }
}

class UiRow extends StatelessWidget {
  final String label, value;
  const UiRow(this.label, this.value, {super.key});
  @override
  Widget build(BuildContext context) {
    final state = UiScope.of(context);
    String shown = value;
    String shownLabel = label;

    // 상품 및 주문 화면에 현재 선택한 상품 정보를 표시합니다.
    if (['B07', 'B08', 'B09', 'C01', 'C03', 'C05'].contains(state.widget.id)) {
      // 상품 가격, 잉크 추가 비용, 배송비를 포함한 금액입니다.
      if (['합계', '총액', '결제 예정 금액'].contains(label)) {
        shown = won(preview.total);
      }

      // 선택한 잉크 옵션을 표시합니다.
      if (label == '잉크') {
        shown = preview.ink;
      }

      // 실제 선택한 상품명과 기본 가격을 표시합니다.
      if (label == '그림 맞춤 도장') {
        shownLabel = preview.product;
        shown = won(preview.base);
      }
    }

    if (state.widget.id == 'D02') {
      if (label.replaceAll(' ', '').contains('주문번호')) {
        shown = preview.selectedOrderId;
      }
      if (label.contains('상품') || label == '주문 내용') {
        shown = preview.selectedOrderProduct;
      }
      if (['그림 맞춤 도장', '일반 도장', '전체 DIY 맞춤 도장'].contains(label)) {
        shownLabel = preview.selectedOrderProduct;
        shown = won(preview.selectedOrderTotal);
      }
      if (label.contains('금액') ||
          label.contains('가격') ||
          ['합계', '총액', '배송비 포함'].contains(label)) {
        shown = won(preview.selectedOrderTotal);
      }
      if (label.contains('상태') || label == '주문 기록') {
        shown = preview.selectedOrderStatus;
      }
      if (label == '주문 기록') {
        shown = '${preview.selectedOrderId} · ${preview.selectedOrderStatus}';
      }
    }

    if (state.widget.id == 'C06' && label == '모의 결제 금액') {
      shown = won(preview.total);
    }
    if (['E07', 'D04'].contains(state.widget.id) && label == '자료 ID') {
      shown = 'PROP-002-${preview.candidate}';
    }
    final links = {
      '내 주문': preview.role == '판매자' ? 'F01' : 'D01',
      '역할 전환': 'A05',
      '공방 이용 안내': 'B06',
    };
    return InkWell(
      onTap: links.containsKey(label) ? () => state.go(links[label]!) : null,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xFFF0EBE2))),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(shownLabel, style: const TextStyle(fontSize: 12)),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                shown,
                textAlign: TextAlign.end,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UiButton extends StatelessWidget {
  final String label;
  final bool secondary, disabled;
  final VoidCallback? onPressed;
  const UiButton(
    this.label, {
    super.key,
    this.secondary = false,
    this.disabled = false,
    this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    final state = UiScope.of(context);
    final blockedWorkStart =
        state.widget.id == 'F02' &&
        label == '작업 시작' &&
        (!preview.selectedFlow.registered || preview.selectedFlow.started);
    final alreadyRegisteredUpload =
        state.widget.id == 'E01' &&
        label == '자료 올리기' &&
        preview.selectedFlow.registered;
    final alternativeAlreadySent =
        state.widget.id == 'F12' &&
        label == '대안 안내 보내기' &&
        preview.selectedFlow.alternativeSentAt != null;
    final mockCancelUnavailable =
        state.widget.id == 'F12' &&
        label == '협의 후 모의 취소' &&
        (preview.role != '판매자' ||
            !preview.canManageProductionIssue(preview.selectedOrderId) ||
            preview.selectedFlow.alternativeSentAt == null);
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(double.infinity, 48)),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      ),
    );
    final VoidCallback? callback =
        disabled ||
            blockedWorkStart ||
            alreadyRegisteredUpload ||
            alternativeAlreadySent ||
            mockCancelUnavailable
        ? null
        : onPressed ??
              () => state.act(
                state.widget.id == 'A05'
                    ? (secondary ? '역할 전환 취소' : '역할 전환 확인')
                    : label,
              );
    final display = state.widget.id == 'A05'
        ? secondary
              ? '${preview.role}로 계속하기'
              : '${preview.role == '판매자' ? '구매자' : '판매자'}로 전환'
        : state.widget.id == 'C03' && label.contains('모의 결제')
        ? '${won(preview.total)} 모의 결제'
        : label;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: secondary
          ? OutlinedButton(
              style: style,
              onPressed: callback,
              child: Text(display, textAlign: TextAlign.center),
            )
          : FilledButton(
              style: style,
              onPressed: callback,
              child: Text(display, textAlign: TextAlign.center),
            ),
    );
  }
}

class UiField extends StatefulWidget {
  final String label, initialValue, error;
  const UiField(this.label, this.initialValue, {super.key, this.error = ''});
  @override
  State<UiField> createState() => _UiFieldState();
}

class _UiFieldState extends State<UiField> {
  late final TextEditingController controller;
  @override
  void initState() {
    super.initState();
    final f = preview.selectedFlow;
    final initial = widget.label == '요청 설명'
        ? f.description
        : widget.label == '제작이 어려운 부분'
        ? f.productionBlockReasonDraft
        : widget.label == '단순화 대안'
        ? f.alternativeProposalDraft
        : preview.fields[widget.label] ??
              widget.initialValue.replaceAll('입력해주세요', '');
    controller = TextEditingController(text: initial);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final label = widget.label;
    final state = UiScope.of(context);
    final sentProductionIssue =
        state.widget.id == 'F12' &&
        preview.selectedFlow.alternativeSentAt != null;
    final options = label == '잉크'
        ? ['구매 안 함', '구매함 (+2,000원)']
        : label == '디자인'
        ? ['결혼식 식권', '선생님 확인', '칭찬 1', '칭찬 2']
        : label == '도안 준비 상태'
        ? ['도안 있음', '추가 커스텀 필요']
        : <String>[];
    Widget field;
    if (options.isNotEmpty) {
      final current = label == '잉크'
          ? preview.ink
          : label == '디자인'
          ? preview.design
          : preview.diy;

      field = DropdownButtonFormField<String>(
        key: ValueKey('${label}_$current'),

        // 선택한 옵션이 없으면 안내 문구를 표시합니다.
        initialValue: options.contains(current) ? current : null,
        hint: const Text('선택해주세요'),
        isExpanded: true,

        decoration: InputDecoration(
          labelText: label,
          errorText: widget.error.isEmpty ? null : widget.error,
        ),

        items: options.map((x) {
          return DropdownMenuItem(value: x, child: Text(x));
        }).toList(),

        // 선택한 옵션을 임시 상태에 저장합니다.
        onChanged: (v) {
          if (v == null) return;

          preview.update(() {
            if (label == '잉크') {
              preview.ink = v;
            } else if (label == '디자인') {
              preview.design = v;
            } else {
              preview.diy = v;
            }
          });
        },
      );
    } else {
      field = TextFormField(
        controller: controller,
        readOnly:
            sentProductionIssue && ['제작이 어려운 부분', '단순화 대안'].contains(label),
        obscureText: label.contains('비밀번호'),
        keyboardType: label == '연락처'
            ? TextInputType.phone
            : label == '이메일'
            ? TextInputType.emailAddress
            : TextInputType.text,
        minLines: label.contains('설명') ? 3 : 1,
        maxLines: label.contains('설명') ? 5 : 1,
        decoration: InputDecoration(
          labelText: label,
          errorText: widget.error.isEmpty ? null : widget.error,
        ),
        onChanged: (v) {
          if (label.contains('비밀번호')) return;
          final f = preview.selectedFlow;
          if (state.widget.id == 'E01' && label == '요청 설명') {
            f.description = v;
          } else if (state.widget.id == 'F12' && label == '제작이 어려운 부분') {
            f.productionBlockReasonDraft = v;
          } else if (state.widget.id == 'F12' && label == '단순화 대안') {
            f.alternativeProposalDraft = v;
          } else {
            preview.fields[label] = v;
          }
        },
        validator: (v) {
          if (!['C01', 'C02', 'A03'].contains(state.widget.id)) return null;
          if (label == '배송 요청사항' || label == '상세 주소') return null;
          if (v == null || v.trim().isEmpty) return '$label 항목을 입력해주세요.';
          if (label == '연락처' && v.replaceAll(RegExp(r'\D'), '').length < 10) {
            return '연락처 형식을 확인해주세요.';
          }
          if (label == '이메일' && !v.contains('@')) return '이메일 형식을 확인해주세요.';
          if (label == '비밀번호' && v.length < 8) return '8자 이상 입력해주세요.';
          return null;
        },
      );
    }
    return Padding(padding: const EdgeInsets.only(bottom: 16), child: field);
  }
}

class UiTabs extends StatefulWidget {
  final List<String> labels;
  final String? orderFilterScreenId;
  const UiTabs(this.labels, {super.key, this.orderFilterScreenId});
  @override
  State<UiTabs> createState() => _UiTabsState();
}

class _UiTabsState extends State<UiTabs> {
  int selected = 0;

  @override
  void initState() {
    super.initState();

    if (widget.orderFilterScreenId != null) {
      final filterIndex = widget.labels.indexOf(
        preview.orderFilterFor(widget.orderFilterScreenId!),
      );
      selected = filterIndex >= 0 ? filterIndex : 0;
    }

    if (widget.labels.contains('구매자 자료') && widget.labels.contains('완성품')) {
      final fileCategoryIndex = widget.labels.indexOf(
        preview.selectedFileCategory,
      );
      selected = fileCategoryIndex >= 0 ? fileCategoryIndex : 0;
    }

    // 모의 결제 재시도 시 기존 성공·실패 선택 상태를 유지합니다.
    if (widget.labels.contains('성공') && widget.labels.contains('실패')) {
      final index = widget.labels.indexOf(preview.paymentResult);

      selected = index >= 0 ? index : 0;
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (int i = 0; i < widget.labels.length; i++)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                selected: selected == i,
                label: Text(widget.labels[i]),
                onSelected: (_) {
                  setState(() => selected = i);
                  if (widget.orderFilterScreenId != null) {
                    preview.setOrderFilter(
                      widget.orderFilterScreenId!,
                      widget.labels[i],
                    );
                  }
                  if (widget.labels.contains('구매자 자료') &&
                      widget.labels.contains('완성품')) {
                    preview.update(
                      () => preview.selectedFileCategory = widget.labels[i],
                    );
                  }
                  if (widget.labels.contains('실패')) {
                    preview.update(
                      () => preview.paymentResult = widget.labels[i],
                    );
                  }
                },
              ),
            ),
        ],
      ),
    ),
  );
}

class UiArt extends StatelessWidget {
  final String caption;
  final bool body;
  final VoidCallback? onTap;
  final String? samplePath;
  const UiArt(
    this.caption, {
    super.key,
    this.body = false,
    this.onTap,
    this.samplePath,
  });
  @override
  Widget build(BuildContext context) {
    final page = UiScope.of(context);
    final candidate = caption.startsWith('A')
        ? 'A'
        : caption.startsWith('B')
        ? 'B'
        : null;
    final selected = page.widget.id == 'E02'
        ? preview.selectedFlow.pendingSample == caption
        : candidate != null && preview.candidate == candidate;
    final selectionScreen = ['E05', 'E06', 'E02'].contains(page.widget.id);
    return InkWell(
      onTap:
          onTap ??
          () {
            if (page.widget.id == 'E02') {
              preview.update(
                () => preview.selectedFlow.pendingSample = caption,
              );
            } else if (selectionScreen) {
              preview.update(() {
                if (candidate != null) preview.candidate = candidate;
                preview.sample = caption;
              });
            } else if (page.widget.id == 'D04') {
              showDialog<void>(
                context: context,
                builder: (dialogContext) => Dialog(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 360,
                        child: InteractiveViewer(
                          child: Image.asset(
                            samplePath ?? 'assets/samples/acorn.jpg',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        child: const Text('닫기'),
                      ),
                    ],
                  ),
                ),
              );
            } else {
              page.go('D04');
            }
          },
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 145),
        margin: const EdgeInsets.only(bottom: 13),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF2ECDF),
          border: Border.all(
            color: selected ? olive : line,
            width: selected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              body ? Icons.inventory_2_outlined : Icons.draw_outlined,
              size: 48,
              color: const Color(0xFF8A684A),
            ),
            const SizedBox(height: 12),
            Text(
              page.widget.id == 'E07'
                  ? '시안 v2 · ${preview.candidate}'
                  : caption,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: Color(0xFF87796B)),
            ),
            if (selected)
              const Text('선택됨', style: TextStyle(color: olive, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

class UiGrid extends StatelessWidget {
  final List<Widget> children;
  const UiGrid(this.children, {super.key});
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = constraints.maxWidth >= 250 ? 2 : 1;
      final width = (constraints.maxWidth - 12 * (columns - 1)) / columns;
      return Wrap(
        spacing: 12,
        runSpacing: 0,
        children: children
            .map((w) => SizedBox(width: width, child: w))
            .toList(),
      );
    },
  );
}

class UiProgress extends StatefulWidget {
  final List<String> labels;
  final int active;
  const UiProgress(this.labels, this.active, {super.key});
  @override
  State<UiProgress> createState() => _UiProgressState();
}

class _UiProgressState extends State<UiProgress> {
  final controller = ScrollController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.hasClients) {
        controller.jumpTo(
          (widget.active * 78.0 - 80)
              .clamp(0.0, controller.position.maxScrollExtent)
              .toDouble(),
        );
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 88,
    child: ListView.separated(
      controller: controller,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      scrollDirection: Axis.horizontal,
      itemCount: widget.labels.length,
      separatorBuilder: (_, _) => const SizedBox(width: 8),
      itemBuilder: (_, i) => SizedBox(
        width: 70,
        child: Column(
          children: [
            CircleAvatar(
              radius: 15,
              backgroundColor: i == widget.active ? olive : soft,
              child: Text(
                i < widget.active ? '✓' : '${i + 1}',
                style: TextStyle(
                  fontSize: 12,
                  color: i == widget.active ? Colors.white : olive,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(widget.labels[i], style: const TextStyle(fontSize: 10)),
          ],
        ),
      ),
    ),
  );
}

class UiBubble extends StatelessWidget {
  final String text;
  final bool mine;
  const UiBubble(this.text, {super.key, this.mine = false});
  @override
  Widget build(BuildContext context) => Align(
    alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
    child: Container(
      constraints: const BoxConstraints(maxWidth: 290),
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: mine ? soft : const Color(0xFFEEE7DA),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12, height: 1.8)),
    ),
  );
}

class UiBadge extends StatelessWidget {
  final String text;
  const UiBadge(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: soft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(color: olive, fontSize: 11)),
    ),
  );
}

class UiCenter extends StatelessWidget {
  final List<Widget> children;
  const UiCenter(this.children, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 45),
    child: UiStack(children),
  );
}

class UiDesktopColumns extends StatelessWidget {
  final List<Widget> children;
  const UiDesktopColumns(this.children, {super.key});
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      if (constraints.maxWidth < 940) return UiStack(children);
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < children.length; i++)
            Expanded(
              flex: i == 0
                  ? 2
                  : i == 1
                  ? 4
                  : 5,
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: children[i],
              ),
            ),
        ],
      );
    },
  );
}

class UiSkeleton extends StatelessWidget {
  const UiSkeleton({super.key});
  @override
  Widget build(BuildContext context) => Container(
    height: 130,
    margin: const EdgeInsets.only(bottom: 18),
    decoration: BoxDecoration(
      color: const Color(0xFFEEE9DF),
      borderRadius: BorderRadius.circular(12),
    ),
  );
}

class UiLoader extends StatelessWidget {
  const UiLoader({super.key});
  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.all(20),
    child: Center(
      child: SizedBox(
        width: 32,
        height: 32,
        child: CircularProgressIndicator(strokeWidth: 3),
      ),
    ),
  );
}

String? routeFor(String id, String label) {
  if (label == '소통방으로 이동' || label == '제작 소통방 열기') {
    return preview.role == '판매자'
        ? preview.selectedSellerRoute
        : preview.selectedBuyerRoute;
  }
  if (label == '파일함 열기') return 'D03';
  if (label == 'DIY 제작 기준 보기') return 'B06';
  if (label.contains('크게 보기')) return 'D04';
  if (label == '수정 시안 새로 올리기' || label == '수정 시안 등록') {
    return preview.selectedOrderProduct == '전체 DIY 맞춤 도장' ? 'F04' : 'F03';
  }
  if (label == '이 시안으로 확정') return 'E07';
  if (label == '협의 후 모의 취소') return 'F13';
  if (label == '최신 시안 보기') return 'E05';
  if (label == '대화·자료 보기') return 'D03';
  if (label == '선택 시안 크게 보기') return 'D04';
  if (label == '세트 A 선택') {
    preview.update(() => preview.candidate = 'A');
    return 'E07';
  }
  const destinations = {
    'A01': 'A02',
    'B07': 'C01',
    'B08': 'C01',
    'B09': 'C01',
    'C01': 'C03',
    'C02': 'C03',
    'C05': 'C03',
    'D04': 'E05',
    'E07': 'E10',
    'E08': 'E05',
    'E09': 'E05',
    'F03': 'F05',
    'F04': 'F05',
    'F12': 'F02',
    'F13': 'G07',
    'G01': 'B02',
    'G03': 'D01',
    'G04': 'E01',
    'G05': 'E05',
    'G06': 'D01',
    'G09': 'E07',
    'G10': 'E01',
    'G11': 'E05',
  };
  if (label.contains('돌아') ||
      label.contains('다시 살펴') ||
      label.contains('아직 받지')) {
    return null;
  }
  if (id == 'C06') return preview.product == '일반 도장' ? 'E17' : 'E01';
  return destinations[id];
}
