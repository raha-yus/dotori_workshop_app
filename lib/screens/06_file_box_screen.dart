import 'package:flutter/material.dart';
import '../notion_ui/screens/d03_screen.dart' as file_ui;

// 주문 과정에서 사용하는 파일을 확인하고 관리하는 화면입니다.
// 팀원이 제작한 D03 파일함 UI를 재사용합니다.
//
// TODO: 주문별 파일 목록을 조회합니다.
// TODO: Attachment 모델과 AppMemory를 연결합니다.
// TODO: 파일 추가 및 자료 확인 기능을 구현합니다.
// TODO: 파일 정보와 주문 정보를 연결합니다.
//
// 실제 파일 업로드 대신 내장 자료 및 가상 파일 정보를 활용합니다.

class FileBoxScreen extends StatelessWidget {
  const FileBoxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const file_ui.D03Screen();
  }
}