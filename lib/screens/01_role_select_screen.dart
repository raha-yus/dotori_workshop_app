import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../notion_ui/widgets/ui_kit.dart'
    show UiBrand, UiText, UiNote, preview;
import '02_home_screen.dart';

// A02 역할 선택 디자인을 적용한 실제 앱 화면입니다.
// 역할 선택 기능은 기존 HomeScreen 연결 방식을 유지합니다.
class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  static const ivory = Color(0xFFFBF9F3);
  static const brown = Color(0xFF432E20);
  static const olive = Color(0xFF70783E);
  static const borderColor = Color(0xFFE2DACC);

  // 구매자 또는 판매자를 선택하면 해당 역할의 홈 화면으로 이동합니다.
  void selectRole(BuildContext context, String role) {
    // Notion UI에서 사용하는 역할 정보를 변경합니다.
    preview.update(() {
      preview.role = role == AppConstants.buyerRole
          ? '구매자'
          : '판매자';
    });

    // 선택한 역할의 홈 화면으로 이동합니다.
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
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 40,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Notion UI의 기존 로고를 사용합니다.
                  const UiBrand(small: true),

                  const UiText(
                    '어떤 역할로 시작할까요?',
                    level: 2,
                  ),

                  // 구매자 선택 카드
                  _roleCard(
                    context,
                    title: '구매자',
                    description: '상품 주문과 시안 확인을 체험해요.',
                    buttonText: '구매자로 시작',
                    role: AppConstants.buyerRole,
                    secondary: false,
                  ),

                  // 판매자 선택 카드
                  _roleCard(
                    context,
                    title: '판매자',
                    description: '자료 확인부터 제작·발송까지 관리해요.',
                    buttonText: '판매자로 시작',
                    role: AppConstants.sellerRole,
                    secondary: true,
                  ),

                  const UiNote(
                    '역할을 바꿔도 같은 주문과 대화가 유지돼요.',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // A02의 UiCard 디자인을 재현한 역할 선택 카드입니다.
  Widget _roleCard(
    BuildContext context, {
    required String title,
    required String description,
    required String buttonText,
    required String role,
    required bool secondary,
  }) {
    final buttonStyle = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(
        Size(double.infinity, 48),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
    );

    final VoidCallback onPressed = () {
      selectRole(context, role);
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDF8),
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          UiText(title, level: 3),
          UiText(description),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: secondary
                ? OutlinedButton(
                    style: buttonStyle,
                    onPressed: onPressed,
                    child: Text(buttonText),
                  )
                : FilledButton(
                    style: buttonStyle,
                    onPressed: onPressed,
                    child: Text(buttonText),
                  ),
          ),
        ],
      ),
    );
  }
}