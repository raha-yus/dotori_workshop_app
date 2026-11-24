import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

// 구매자와 판매자의 메인 화면을 관리하는 파일입니다.
// 역할 선택 화면에서 전달받은 역할에 따라 화면을 구분합니다.

class HomeScreen extends StatelessWidget {
  // 현재 선택한 사용자 역할
  final String role;

  // 사용자 역할을 전달받는 생성자
  const HomeScreen({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    // 사용자 역할에 따라 화면 제목을 결정합니다.
    final bool isBuyer = role == AppConstants.buyerRole;

    final String screenTitle = isBuyer ? '구매자 홈' : '판매자 홈';

    return Scaffold(
      // 화면 상단 제목
      appBar: AppBar(
        title: Text(screenTitle),
        centerTitle: true,
      ),

      // 화면 본문
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 선택한 역할에 따른 안내 문구
            Text(
              isBuyer
                  ? '구매자 화면입니다.'
                  : '판매자 화면입니다.',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // 현재 선택한 역할 표시
            Text(
              '현재 역할: $role',
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}