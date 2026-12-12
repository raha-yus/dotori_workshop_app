import 'package:flutter/material.dart';

import 'screens/role_select_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_screen.dart';
import 'screens/my_orders_screen.dart';
import 'screens/conversation_screen.dart';
import 'screens/file_box_screen.dart';
import 'screens/proposal_screen.dart';
import 'screens/order_progress_screen.dart';
import 'screens/seller_order_screen.dart';
import 'screens/checkout_screen.dart';

import 'constants/app_constants.dart';
import 'notion_ui/screen_registry.dart';
import 'notion_ui/widgets/ui_kit.dart'
    show dotoriTheme, appScreenBuilders, preview, uiCatalogEnabled;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 실제 앱에서는 개발용 UI 카탈로그 이동 버튼을 숨깁니다.
    uiCatalogEnabled = false;

    // 실제 앱에서 사용할 화면 경로를 등록합니다.
    final routes = <String, WidgetBuilder>{
      ...screenBuilders,
      
      // 구매자 및 판매자의 역할별 홈 화면
      'B01': (context) => HomeScreen(
        role: preview.role == '판매자'
            ? AppConstants.sellerRole
            : AppConstants.buyerRole,
      ),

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

      // 상품 옵션 화면
      'B07': (context) => const ProductScreen(
        productName: '일반 도장',
        showOptions: true,
      ),
      'B08': (context) => const ProductScreen(
        productName: '그림 맞춤 도장',
        showOptions: true,
      ),
      'B09': (context) => const ProductScreen(
        productName: '전체 DIY 맞춤 도장',
        showOptions: true,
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
    };

    // 모달 화면에서도 동일한 화면 등록 정보를 사용합니다.
    appScreenBuilders = routes;

    return MaterialApp(
      title: '도토리 공방',
      debugShowCheckedModeBanner: false,

      // 기존 Notion UI의 디자인 테마를 적용합니다.
      theme: dotoriTheme(),

      // 실제 앱의 시작 화면입니다.
      home: const RoleSelectScreen(),

      // 화면 이동 경로를 등록합니다.
      routes: routes,
    );
  }
}