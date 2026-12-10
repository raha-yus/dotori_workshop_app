// 디자인 시안 및 제안 정보를 관리하는 데이터 모델 파일입니다.
// 판매자가 전달한 디자인 시안과 구매자의 승인 여부를 저장합니다.

class Proposal {
  // 시안 제목
  final String title;

  // 시안 파일 정보
  final String filePath;

  // 시안 설명
  final String description;

  // 구매자의 승인 여부
  bool isApproved;

  // 제안 데이터를 생성하는 생성자
  Proposal({
    required this.title,
    required this.filePath,
    required this.description,
    this.isApproved = false,
  });
}