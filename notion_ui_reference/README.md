# 도토리 공방 · Flutter 전용 전체 UI

기존 로고를 중심으로 아이보리·브라운·올리브를 사용한 **Flutter UI 검토용 소스**입니다. HTML·CSS·WebView·외부 패키지·외부 API를 사용하지 않습니다.

## 제공 범위

- 모바일 67개 + PC 배치 2개, 총 69개 독립 화면 클래스와 Dart 파일.
- 화면마다 상단 격자 아이콘 → 전체 UI 목록 → 번호/제목 검색으로 모든 UI 확인.
- 기본 시작 화면은 A01, 구매자·판매자 선택 후 해당 메인으로 이동.
- 원본 로고·홈 공방 배너·샘플 그림을 assets에 포함.
- 네이티브 하단 옵션창·확인 대화상자, 필드 입력, 옵션 단일 선택, 가격 계산, 후보 선택, 샘플 선택, 메시지 입력 UI.
- 진행표는 대화 스크롤과 분리해서 상단 고정, 현재 단계로 가로 스크롤, 접기/펼치기.
- PC 레이아웃은 LayoutBuilder와 Row/Expanded로 대응.

## 중요한 구분

이 산출물은 **UI 검토용 Flutter 소스**입니다. 각 주문·시안·배송 화면에는 예시 데이터가 들어 있습니다. 화면 선택과 기본 UI 입력은 연결했지만, 주문별 저장소·승인 이력·파일 버전 검증·상태 머신·판매자 권한 검사는 구현 완료가 아닙니다. 실패·빈 상태 화면은 전체 UI 목록에서 따로 열어 검토합니다. 탭은 선택 모양을 확인하는 UI이며 실제 주문 목록 필터링은 저장소 연결 시 구현합니다. 실제 계정·파일 업로드·결제·배송 서비스는 없습니다.

**현재 환경에는 Flutter/Dart SDK가 없어 `flutter analyze`, 실행 및 기기별 렌더링 검증을 수행하지 못했습니다.** 아래 명령으로 검증한 뒤 제출용 앱에 통합하세요. 컴파일 통과나 모든 기능 완성을 보장하는 파일로 표시하지 않습니다.

## 실행 준비

Flutter SDK가 설치된 PC에서 이 폴더에 터미널을 열고 다음을 실행합니다. Flutter 3.22 이상 환경을 권장합니다. 프로젝트 플랫폼 폴더는 Flutter 도구로 생성합니다.

```sh
flutter create --platforms=android,web,windows --project-name dotori_flutter_ui .
flutter pub get
flutter analyze
flutter run -d chrome
```

macOS/Linux에서 쓰면 플랫폼 목록을 해당 운영체제에 맞게 바꿉니다. `flutter create`가 만든 기본 `test/widget_test.dart`는 기본 카운터 예제용이므로 제거하거나 이 UI에 맞게 교체합니다. 제공된 lib와 pubspec을 유지하고 플랫폼 파일만 생성합니다. 새 폴더에 만들었다면 제공된 lib·assets·pubspec.yaml을 복사해서 사용합니다.

## 구조

| 위치 | 용도 |
| --- | --- |
| lib/main.dart | 앱·전체 UI 검색 목록 |
| lib/screen_registry.dart | 69개 화면 라우팅·목록 |
| lib/screens/ | 화면당 Dart 클래스 1개 |
| lib/widgets/ui_kit.dart | 공통 색·컴포넌트·UI 입력·시연 화면 이동 |
| assets/brand/ | 제공받은 로고와 공방 그림 원본 |
| assets/samples/ | 제공받은 그림을 시연용으로 사용 |
| screen_manifest.json | 화면 번호·설명·코드 경로 |

## 통합 시

PreviewState는 UI 검토용 상태입니다. 실제 과제에서는 Product/Order/Message/Attachment/Proposal/Approval/StatusHistory 모델과 공통 InMemory Repository로 연결하세요. 기존 데이터가 있는 프로젝트에는 main.dart·라우팅을 통째로 덮어쓰지 말고 화면과 공통 컴포넌트를 기능별로 가져오세요.

## 확정 전 자료

실제 상품 사진·일반 도장 4종 도안·후보 시안·완성품 사진은 자리표시자입니다. 잉크 종류/색상, 소재, 제작 기간, 수정 횟수는 확정 판매 조건으로 표시하지 않습니다.
