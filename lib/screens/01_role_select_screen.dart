import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '02_home_screen.dart';

// 구매자와 판매자의 역할을 선택하는 화면입니다.
// 선택한 역할에 따라 해당 메인 화면으로 이동합니다.

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  // 선택한 역할을 메인 화면으로 전달하는 함수
  void selectRole(BuildContext context, String role) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HomeScreen(
          role: role,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 화면 상단 제목
      appBar: AppBar(
        title: const Text('도토리 공방'),
        centerTitle: true,
      ),

      // 화면 본문
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 역할 선택 안내 문구
            const Text(
              '사용자 역할을 선택해 주세요.',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // 구매자 선택 버튼
            ElevatedButton(
              onPressed: () {
                selectRole(
                  context,
                  AppConstants.buyerRole,
                );
              },
              child: const Text('구매자로 시작하기'),
            ),

            const SizedBox(height: 16),

            // 판매자 선택 버튼
            ElevatedButton(
              onPressed: () {
                selectRole(
                  context,
                  AppConstants.sellerRole,
                );
              },
              child: const Text('판매자로 시작하기'),
            ),
          ],
        ),
      ),
    );
  }
}