import 'package:flutter/material.dart';

import 'screens/01_role_select_screen.dart';
// 앱의 첫 실행 지점입니다.
// runApp()을 통해 Flutter 앱의 최상위 위젯을 실행합니다.
void main() {
  runApp(const MyApp());
}

// 앱 전체의 기본 구조와 환경을 설정하는 위젯입니다.
// StatelessWidget을 사용하여 기본 앱 구조를 구성합니다.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp은 앱의 기본 설정 및 화면 구성을 담당합니다.
    return MaterialApp(
      // 앱 이름을 지정합니다.
      title: '도토리 공방',

      // 디버그 표시 제거
      debugShowCheckedModeBanner: false,

      // 앱 실행 시 가장 먼저 표시할 화면을 연결하는 부분입니다.
      // 추후 screens 폴더의 역할 선택 화면 위젯을 연결할 예정입니다.
      // 앱의 첫 화면 설정
      home: const RoleSelectScreen(),
    );
  }
}

// Firebase 초기화
// 앱이 실행되기 전에 Firebase 프로젝트와 연결합니다.
//
// Firebase 서비스를 사용하기 위해 필요한 초기화 작업을 수행하며,
// 초기화가 완료된 후 앱을 실행합니다.