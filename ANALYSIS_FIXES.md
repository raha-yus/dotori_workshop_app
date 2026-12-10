# 분석 지적 16개 수정

사용자가 제공한 flutter analyze 결과는 info 16개, error/warning 없음입니다.

- 파일명 규칙 10개: main copy.dart → main_copy.dart, 기존 화면 파일 01~09 숫자 접두어 제거. 모든 Dart import 참조도 함께 변경.
- 문자열 보간 중괄호 1개: StringBuffer 출력과 원 접미사를 분리한 인접 문자열 사용.
- 공개 API의 비공개 타입 3개: _UiPageState → UiPageState, 클래스와 모든 참조 일괄 변경.
- Dropdown value 폐기 안내 1개: initialValue로 교체하고 선택값 변경 시 동기화되는 key 지정.
- 불필요한 __ 매개변수 1개: Dart 와일드카드 _ 사용.

디자인·화면 구성·가격·기존 데이터는 변경하지 않았습니다.
원본 백업 텍스트는 과거 파일명을 유지합니다.
수정 후 로컬 flutter analyze 재검증과 flutter test 실행은 아직 필요합니다.

## 적용
기존 폴더와 구분되는 새 폴더에 압축 해제합니다. 예전 폴더 위에 덮어쓰면 옛 파일명이 남아 같은 지적이 반복될 수 있습니다.
VS Code에서 새 ZIP 내부 dotori_workshop_app 폴더(pubspec.yaml 있는 위치)를 엽니다.

```powershell
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

각 명령의 결과를 확인하며 순서대로 진행합니다.
