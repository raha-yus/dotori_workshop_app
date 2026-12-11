
// 디자인 시안 및 제안 정보를 관리하는 데이터 모델 파일입니다.
// 판매자가 전달한 디자인 시안의 정보와 설명을 저장합니다.

class Proposal {
  // 시안 ID
  final String proposalId;

  // 시안이 연결된 주문 ID
  final String orderId;

  // 시안 제목
  final String title;

  // 시안 설명
  final String description;

  // 시안 후보 구분 (A, B 또는 DIY)
  final String candidate;

  // 후보 B 등록 여부
  final bool hasCandidateB;

  // 시안 버전
  final int version;

  // 시안을 등록한 판매자 ID
  final String sellerId;

  // 시안 등록 시간
  final DateTime createdAt;

  // 시안 데이터를 생성하는 생성자
  Proposal({
    required this.proposalId,
    required this.orderId,
    required this.title,
    required this.description,
    this.candidate = '',
    this.hasCandidateB = false,
    required this.version,
    required this.sellerId,
    required this.createdAt,
  });

  // 시안 데이터를 Map 형태로 변환합니다.
  Map<String, dynamic> toMap() {
    return {
      'proposalId': proposalId,
      'orderId': orderId,
      'title': title,
      'description': description,
      'candidate': candidate,
      'hasCandidateB': hasCandidateB,
      'version': version,
      'sellerId': sellerId,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Map 데이터를 Proposal 객체로 변환합니다.
  factory Proposal.fromMap(Map<String, dynamic> map) {
    return Proposal(
      proposalId: map['proposalId']?.toString() ?? '',
      orderId: map['orderId']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      candidate: map['candidate']?.toString() ?? '',
      hasCandidateB: map['hasCandidateB'] == true,
      version: (map['version'] as num?)?.toInt() ?? 1,
      sellerId: map['sellerId']?.toString() ?? '',
      createdAt: DateTime.parse(map['createdAt'].toString()),
    );
  }
}

// 참고: 실제 시안 이미지 파일은 서버에 업로드하지 않습니다.
// 시안의 제목, 설명, 버전 등의 정보만 관리합니다.
// 승인 여부와 수정 요청은 approval.dart에서 별도로 관리합니다.
