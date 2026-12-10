# 도토리 공방 · 실행 안내

## 가장 먼저
ZIP을 새 폴더에 압축 해제하세요. 압축 파일 안에서 직접 실행하지 않습니다.
VS Code에서 **pubspec.yaml이 보이는 dotori_workshop_app 폴더**를 엽니다.
바깥쪽 ZIP 이름 폴더를 열었다면 터미널에서 먼저 아래를 실행합니다.

```powershell
cd .\dotori_workshop_app
```

## 실행
VS Code → 터미널 → 새 터미널에서 한 줄씩 실행합니다.

```powershell
flutter pub get
flutter run -d chrome
```

첫 명령이 오류 없이 끝난 뒤 다음 명령을 실행하세요.
Chrome이 열리고 원본 로고·시작 화면이 나타나면 체험 시작 → 역할 선택 → 구매자/판매자 화면을 확인합니다.
화면 상단 격자 아이콘에서는 전체 UI 목록을 볼 수 있습니다.

## 실행 중 작업
- 코드 저장 후 실행 중인 터미널에서 소문자 r: 핫 리로드.
- 대문자 R: 앱 재시작. 모의 UI 데이터가 초기화될 수 있습니다.
- q: 실행 종료.
- 새로고침·종료 뒤에는 모의 데이터가 유지되지 않습니다. Firebase 저장 완료 상태가 아닙니다.

## 문제 해결
- Expected to find project root: 현재 폴더에 pubspec.yaml이 있는지 확인하세요. 보통 cd .\dotori_workshop_app으로 한 단계 들어가면 됩니다.
- flutter 명령을 찾지 못함: Flutter PATH를 확인하고 VS Code와 터미널을 다시 여세요.
- 의존성·컴파일 오류: 첫 오류 메시지부터 확인하며 pub upgrade를 임의로 실행하지 않습니다.
- 실행 중 Waiting for connection: Chrome 창이 열리는지 확인하고 기다립니다. 계속 멈추면 터미널 마지막 오류와 함께 확인합니다.

## 다음 검수 명령 — 아직 통과 확인 전
```powershell
flutter analyze
flutter test
```

## 이 파일의 확인 상태
사용자가 2026-12-07 채팅에서 이 통합본이 정상 실행된다고 보고했습니다.
제작 환경에서 Flutter SDK 실행 검증을 수행한 것으로 표시하지 않습니다.
69개 화면 모두의 버튼·상태·기기별 표시가 검수되었다는 뜻은 아닙니다.
진행 상태는 PROGRESS_CHECKLIST.md를 확인하세요.
