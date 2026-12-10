import 'package:flutter/material.dart';

class ProductScreen extends StatefulWidget {
  final String productName;

  const ProductScreen({super.key, required this.productName});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  static const brown = Color(0xFF432E20);
  static const olive = Color(0xFF70783E);

  bool addInk = false;
  String design = '결혼식 식권';
  String diyType = '도안 있음';

  bool get isStandard => widget.productName == '일반 도장';
  bool get isDiy => widget.productName == '전체 DIY 맞춤 도장';

  int get basePrice {
    if (isStandard) return 15000;
    if (isDiy) return 30000;
    return 20000;
  }

  int get totalPrice => basePrice + (addInk ? 2000 : 0) + 2000;

  String money(int value) {
    return '${value.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match[1]},')}원';
  }

  String get description {
    if (isStandard) {
      return '결혼식 식권·선생님 확인·칭찬 문구 등 '
          '준비된 디자인 중 선택하는 도장입니다.';
    }
    if (isDiy) {
      return '몸체와 고무 도장면을 함께 맞춤 제작합니다. '
          '도안이 있으면 전달하고, 없으면 원하는 아이디어를 '
          '바탕으로 시안을 준비합니다.';
    }
    return '구매자가 전달한 그림이나 글씨에 맞춰 '
        '고무 도장면을 제작합니다. 몸체는 기본형을 사용합니다.';
  }

  void showSelection() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                '선택 내용 확인',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _summaryRow('상품', widget.productName),
              if (isStandard) _summaryRow('디자인', design),
              if (isDiy) _summaryRow('도안 준비 상태', diyType),
              _summaryRow('잉크 추가', addInk ? '추가함' : '추가 안 함'),
              _summaryRow('상품 금액', money(basePrice)),
              _summaryRow('잉크 추가금', money(addInk ? 2000 : 0)),
              _summaryRow('배송비', money(2000)),
              const Divider(height: 28),
              _summaryRow('합계', money(totalPrice)),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => Navigator.pop(sheetContext),
                child: const Text('선택 내용으로 돌아가기'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label)),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.productName)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFEFDF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.image_outlined, size: 48, color: olive),
                    SizedBox(height: 12),
                    Text('상품 사진 준비 중'),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                widget.productName,
                style: const TextStyle(
                  color: brown,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                money(basePrice),
                style: const TextStyle(
                  color: olive,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                description,
                style: const TextStyle(fontSize: 16, height: 1.7),
              ),
              const SizedBox(height: 16),
              const Text('도장면 지름 4.5cm 고정 · 수량 1개'),
              const Divider(height: 40),

              if (isStandard) ...[
                DropdownButtonFormField<String>(
                  initialValue: design,
                  decoration: const InputDecoration(labelText: '디자인 선택'),
                  items: ['결혼식 식권', '선생님 확인', '칭찬 1', '칭찬 2'].map((value) {
                    return DropdownMenuItem(value: value, child: Text(value));
                  }).toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => design = value);
                  },
                ),
                const SizedBox(height: 20),
              ],

              if (isDiy) ...[
                DropdownButtonFormField<String>(
                  initialValue: diyType,
                  decoration: const InputDecoration(labelText: '도안 준비 상태'),
                  items: ['도안 있음', '추가 커스텀 필요'].map((value) {
                    return DropdownMenuItem(value: value, child: Text(value));
                  }).toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => diyType = value);
                  },
                ),
                const SizedBox(height: 20),
              ],

              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('잉크 추가'),
                subtitle: const Text('선택 시 2,000원 추가'),
                value: addInk,
                onChanged: (value) {
                  setState(() => addInk = value);
                },
              ),
              const SizedBox(height: 16),
              _summaryRow('상품 금액', money(basePrice)),
              _summaryRow('잉크 추가금', money(addInk ? 2000 : 0)),
              _summaryRow('배송비', money(2000)),
              const Divider(height: 28),
              _summaryRow('합계', money(totalPrice)),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: showSelection,
                child: const Text('선택 내용 확인'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
