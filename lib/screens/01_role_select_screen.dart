import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '02_home_screen.dart';

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  static const ivory = Color(0xFFFBF9F3);
  static const brown = Color(0xFF432E20);
  static const olive = Color(0xFF70783E);
  static const borderColor = Color(0xFFE2DACC);

  // 기존 역할 전달·화면 이동 유지
  void selectRole(BuildContext context, String role) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HomeScreen(role: role),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ivory,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 원본 로고 연결 전 임시 표시
                  const Center(
                    child: CircleAvatar(
                      radius: 42,
                      backgroundColor: Color(0xFFEFEFDF),
                      child: Text('🌰', style: TextStyle(fontSize: 42)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    '도토리 공방',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: brown,
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '작은 도장, 나만의 이야기',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: olive, fontSize: 16),
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    '어떤 역할로 시작할까요?',
                    style: TextStyle(
                      color: brown,
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '이용할 역할을 선택해주세요.',
                    style: TextStyle(color: brown, fontSize: 14),
                  ),
                  const SizedBox(height: 24),

                  _roleCard(
                    title: '구매자로 시작하기',
                    description: '도장을 고르고 나만의 제작을 의뢰해요.',
                    icon: Icons.shopping_bag_outlined,
                    onTap: () {
                      selectRole(context, AppConstants.buyerRole);
                    },
                  ),
                  const SizedBox(height: 16),

                  _roleCard(
                    title: '판매자로 시작하기',
                    description: '주문을 확인하고 제작 과정을 관리해요.',
                    icon: Icons.handyman_outlined,
                    onTap: () {
                      selectRole(context, AppConstants.sellerRole);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _roleCard({
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFEFDF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: olive, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: brown,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: const TextStyle(
                        color: brown,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: olive),
            ],
          ),
        ),
      ),
    );
  }
}