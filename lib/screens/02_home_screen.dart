import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '03_product_screen.dart';

class HomeScreen extends StatelessWidget {
  final String role;

  const HomeScreen({
    super.key,
    required this.role,
  });

  static const ivory = Color(0xFFFBF9F3);
  static const brown = Color(0xFF432E20);
  static const olive = Color(0xFF70783E);
  static const borderColor = Color(0xFFE2DACC);

  @override
  Widget build(BuildContext context) {
    final isBuyer = role == AppConstants.buyerRole;

    return Scaffold(
      backgroundColor: ivory,
      appBar: AppBar(
        backgroundColor: ivory,
        foregroundColor: brown,
        title: const Text(
          '도토리 공방',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Center(
              child: Text(
                isBuyer ? '구매자' : '판매자',
                style: const TextStyle(
                  color: olive,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: isBuyer ? _buyerContent(context) : _sellerContent(),
          ),
        ),
      ),
    );
  }

  List<Widget> _buyerContent(BuildContext context) {
    return [
      _banner(
        title: '작은 도장,\n나만의 이야기',
        description: '준비된 디자인부터 몸체까지,\n원하는 맞춤 범위로 만들어보세요.',
        icon: Icons.auto_awesome_outlined,
      ),
      const SizedBox(height: 32),
      const Text(
        '어떤 도장을 만들까요?',
        style: TextStyle(
          color: brown,
          fontSize: 23,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 8),
      const Text('나에게 맞는 제작 방식을 골라보세요.', style: TextStyle(color: brown)),
      const SizedBox(height: 20),

      _productCard(
        context,
        title: '일반 도장',
        description: '준비된 디자인 중 선택해요.',
        detail: '결혼식 식권 · 선생님 확인 · 칭찬 1 · 칭찬 2',
        price: '15,000원',
        icon: Icons.verified_outlined,
      ),
      _productCard(
        context,
        title: '그림 맞춤 도장',
        description: '내 그림과 글씨를 도장면에 담아요.',
        detail: '기본 몸체 + 구매자 도안에 맞춘 고무 도장면',
        price: '20,000원',
        icon: Icons.draw_outlined,
      ),
      _productCard(
        context,
        title: '전체 DIY 맞춤 도장',
        description: '몸체부터 도장면까지 함께 만들어요.',
        detail: '도안 있음 / 추가 커스텀 필요',
        price: '30,000원',
        icon: Icons.design_services_outlined,
      ),

      const SizedBox(height: 8),
      const Text(
        '도장면 지름 4.5cm 고정\n'
        '잉크 추가 선택 2,000원 · 배송비 주문당 2,000원',
        style: TextStyle(color: brown, fontSize: 13, height: 1.8),
      ),
      const SizedBox(height: 24),
    ];
  }

  List<Widget> _sellerContent() {
    return [
      _banner(
        title: '제작을 이어가는\n공방 작업실',
        description: '주문 자료와 시안을 확인하고\n구매자와 제작 과정을 함께해요.',
        icon: Icons.handyman_outlined,
      ),
      const SizedBox(height: 32),
      const Text(
        '주문·제작 관리',
        style: TextStyle(
          color: brown,
          fontSize: 23,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 20),
      _infoCard(
        icon: Icons.folder_open_outlined,
        title: '주문 자료와 시안',
        description: '구매자가 올린 자료를 확인하고 시안을 준비해요.',
      ),
      _infoCard(
        icon: Icons.forum_outlined,
        title: '제작 소통',
        description: '수정 의견과 질문을 대화로 확인해요.',
      ),
      _infoCard(
        icon: Icons.local_shipping_outlined,
        title: '완성품 확인과 발송',
        description: '구매자의 완성품 확인 후 발송을 진행해요.',
      ),
    ];
  }

  Widget _banner({
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFDF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: olive, size: 36),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(
              color: brown,
              fontSize: 30,
              height: 1.3,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: const TextStyle(color: brown, fontSize: 15, height: 1.7),
          ),
        ],
      ),
    );
  }

  Widget _productCard(
    BuildContext context, {
    required String title,
    required String description,
    required String detail,
    required String price,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: olive, size: 30),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              color: brown,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(description, style: const TextStyle(color: brown, fontSize: 15)),
          const SizedBox(height: 6),
          Text(
            detail,
            style: const TextStyle(color: brown, fontSize: 13, height: 1.6),
          ),
          const SizedBox(height: 18),
          Text(
            price,
            style: const TextStyle(
              color: olive,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductScreen(productName: title),
                  ),
                );
              },
              child: const Text('상품 자세히 보기'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(icon, color: olive, size: 30),
        title: Text(
          title,
          style: const TextStyle(
            color: brown, fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            description,
            style: const TextStyle(color: brown, height: 1.6),
          ),
        ),
      ),
    );
  }
}