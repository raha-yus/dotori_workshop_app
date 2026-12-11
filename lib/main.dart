import 'package:flutter/material.dart';

import 'screens/01_role_select_screen.dart';
import 'screens/03_product_screen.dart';
import 'screens/04_my_orders_screen.dart';
import 'screens/05_conversation_screen.dart';
import 'screens/06_file_box_screen.dart';
import 'screens/07_proposal_screen.dart';
import 'screens/08_order_progress_screen.dart';
import 'screens/09_seller_order_screen.dart';
import 'screens/10_checkout_screen.dart';

import 'constants/app_constants.dart';
import 'notion_ui/screen_registry.dart';
import 'notion_ui/widgets/ui_kit.dart' show dotoriTheme;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '도토리 공방',
      debugShowCheckedModeBanner: false,

      // 기존 Notion UI의 디자인 테마를 적용합니다.
      theme: dotoriTheme(),

      // 실제 앱의 시작 화면입니다.
      home: const RoleSelectScreen(),

      // Notion UI의 기본 경로를 등록하고,
      // 실제 앱 화면을 거치도록 필요한 경로를 재설정합니다.
      routes: {
        ...screenBuilders,

        // 상품 상세 화면
        'B03': (context) => const ProductScreen(
          productName: '일반 도장',
        ),

        'B04': (context) => const ProductScreen(
          productName: '그림 맞춤 도장',
        ),

        'B05': (context) => const ProductScreen(
          productName: '전체 DIY 맞춤 도장',
        ),

        // 주문 및 모의 결제
        'C01': (context) => const CheckoutScreen(screenId: 'C01'),
        'C02': (context) => const CheckoutScreen(screenId: 'C02'),
        'C03': (context) => const CheckoutScreen(screenId: 'C03'),
        'C04': (context) => const CheckoutScreen(screenId: 'C04'),
        'C05': (context) => const CheckoutScreen(screenId: 'C05'),
        'C06': (context) => const CheckoutScreen(screenId: 'C06'),

        // 구매자 주문 목록
        'D01': (context) => const MyOrdersScreen(),

        // 주문 관련 파일함
        'D03': (context) => const FileBoxScreen(),

        // 디자인 시안 관리
        'E05': (context) => const ProposalScreen(screenId: 'E05'),
        'E06': (context) => const ProposalScreen(screenId: 'E06'),
        'E07': (context) => const ProposalScreen(screenId: 'E07'),
        'E08': (context) => const ProposalScreen(screenId: 'E08'),
        'E09': (context) => const ProposalScreen(screenId: 'E09'),

        // 주문 진행 관리
        'E10': (context) => const OrderProgressScreen(screenId: 'E10'),
        'E11': (context) => const OrderProgressScreen(screenId: 'E11'),
        'E12': (context) => const OrderProgressScreen(screenId: 'E12'),
        'E13': (context) => const OrderProgressScreen(screenId: 'E13'),
        'E14': (context) => const OrderProgressScreen(screenId: 'E14'),
        'E15': (context) => const OrderProgressScreen(screenId: 'E15'),
        'E16': (context) => const OrderProgressScreen(screenId: 'E16'),

        // 구매자 일반 도장 소통방
        'E17': (context) => const ConversationScreen(
          role: AppConstants.buyerRole,
          productName: '일반 도장',
        ),

        // 판매자 주문 관리
        'F01': (context) => const SellerOrderScreen(screenId: 'F01'),

        // 판매자 접수 자료 확인
        'F02': (context) => const ConversationScreen(
          role: AppConstants.sellerRole,
          productName: '',
        ),

        // 판매자 제작 및 주문 진행 관리
        'F03': (context) => const SellerOrderScreen(screenId: 'F03'),
        'F04': (context) => const SellerOrderScreen(screenId: 'F04'),
        'F05': (context) => const SellerOrderScreen(screenId: 'F05'),
        'F06': (context) => const SellerOrderScreen(screenId: 'F06'),
        'F07': (context) => const SellerOrderScreen(screenId: 'F07'),
        'F08': (context) => const SellerOrderScreen(screenId: 'F08'),
        'F09': (context) => const SellerOrderScreen(screenId: 'F09'),
        'F10': (context) => const SellerOrderScreen(screenId: 'F10'),
        'F11': (context) => const SellerOrderScreen(screenId: 'F11'),
        'F12': (context) => const SellerOrderScreen(screenId: 'F12'),
        'F13': (context) => const SellerOrderScreen(screenId: 'F13'),
      },
    );
  }
}