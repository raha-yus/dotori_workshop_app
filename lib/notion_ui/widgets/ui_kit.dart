import 'package:flutter/material.dart';

const ivory = Color(0xFFFBF9F3);
const brown = Color(0xFF432E20);
const olive = Color(0xFF70783E);
const line = Color(0xFFE2DACC);
const soft = Color(0xFFEFEFDF);

ThemeData dotoriTheme() => ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: ivory,
  colorScheme: ColorScheme.fromSeed(seedColor: olive, primary: olive, surface: ivory),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: brown, fontSize: 14, height: 1.6),
    titleLarge: TextStyle(color: brown, fontSize: 23, fontWeight: FontWeight.w700),
  ),
  appBarTheme: const AppBarTheme(backgroundColor: ivory, foregroundColor: brown, centerTitle: false, elevation: 0),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: line)),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: line)),
    contentPadding: const EdgeInsets.all(14),
  ),
);

// UI preview state only. Production Order/Repository data is intentionally separate.
class PreviewState extends ChangeNotifier {
  String role = '구매자';
  String product = '그림 맞춤 도장';
  String design = '선생님 확인';
  String ink = '구매 안 함';
  String diy = '도안 있음';
  String candidate = 'A';
  String sample = '';
  String paymentResult = '성공';
  final Map<String, String> fields = {};
  final Map<String, List<PreviewMessage>> messages = {};
  int get base => product == '일반 도장' ? 15000 : product == '전체 DIY 맞춤 도장' ? 30000 : 20000;
  int get total => base + (ink == '구매함 (+2,000원)' ? 2000 : 0) + 2000;
  void update(VoidCallback edit) { edit(); notifyListeners(); }
}

class PreviewMessage {
  final String role;
  final String text;
  const PreviewMessage(this.role, this.text);
}

final preview = PreviewState();

String won(int value) {
  final digits = value.toString();
  final out = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) out.write(',');
    out.write(digits[i]);
  }
  out.write('원');
  return out.toString();
}

class ScreenInfo {
  final String id, title, group, description;
  const ScreenInfo(this.id, this.title, this.group, this.description);
}

class UiPage extends StatefulWidget {
  final String id, title, mode, action;
  final List<Widget> children;
  const UiPage({super.key, required this.id, required this.title, required this.children, this.mode = 'page', this.action = ''});
  @override
  State<UiPage> createState() => UiPageState();
}

class UiPageState extends State<UiPage> {
  final form = GlobalKey<FormState>();
  final message = TextEditingController();
  final focus = FocusNode();
  bool collapsed = false;
  bool busy = false;
  final scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    if (widget.id == 'B07') preview.product = '일반 도장';
    if (widget.id == 'B08') preview.product = '그림 맞춤 도장';
    if (widget.id == 'B09') preview.product = '전체 DIY 맞춤 도장';
    preview.addListener(refresh);
  }
  void refresh() { if (mounted) setState(() {}); }
  @override
  void dispose() {
    preview.removeListener(refresh);
    message.dispose(); focus.dispose(); scroll.dispose();
    super.dispose();
  }

  void go(String id) {
    // Closing a sheet/dialog before pushing prevents stacked modals.
    if (widget.mode == 'sheet' || widget.mode == 'dialog') {
      final navigator = Navigator.of(context);
      if (ModalRoute.of(context) is PopupRoute) navigator.pop();
      navigator.pushNamed(id);
    } else {
      Navigator.of(context).pushNamed(id);
    }
  }

  void feedback(String value) {
    message.text = value;
    message.selection = TextSelection.collapsed(offset: value.length);
    focus.requestFocus();
  }

  Future<void> act(String label) async {
    if (busy) return;
    final id = widget.id;
    if (label == '수정 요청' || label == '질문하기') {
      feedback(label == '수정 요청' ? '수정부분 문의 하기\n' : '완성품에 대해 질문드려요.\n');
      return;
    }
    if (label.contains('샘플 선택') || label == '내장 샘플 선택') {
      await showModalBottomSheet<void>(
        context: context, isScrollControlled: true, useSafeArea: true,
        builder: (context) => SafeArea(child: Padding(
          padding: const EdgeInsets.all(20), child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Text('내장 샘플 선택', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            for (final name in ['그림 샘플 01', '글씨 샘플 02', '몸체 샘플 03', '도장면 샘플 04'])
              ListTile(leading: ClipRRect(borderRadius: BorderRadius.circular(6), child: Image.asset('assets/samples/acorn.jpg', width: 44, height: 44, fit: BoxFit.cover)), title: Text(name), subtitle: const Text('시연용 샘플 · 동일 도토리 원본'),
                onTap: () { preview.update(() => preview.sample = name); Navigator.pop(context); }),
          ]),
        )),
      );
      return;
    }
    if (label == '구매하기') {
      final target = {'B03': 'B07', 'B04': 'B08', 'B05': 'B09'}[id] ?? 'B08';
      preview.update(() { preview.product = id == 'B03' ? '일반 도장' : id == 'B05' ? '전체 DIY 맞춤 도장' : '그림 맞춤 도장'; });
      await openUiModal(context, target, false);
      return;
    }
    if (id == 'A02') {
      preview.update(() => preview.role = label.contains('판매자') ? '판매자' : '구매자');
      go(preview.role == '판매자' ? 'F01' : 'B01'); return;
    }
    if (id == 'A05') {
      preview.update(() => preview.role = label.contains('판매자') ? '판매자' : '구매자');
      go(preview.role == '판매자' ? 'F01' : 'B01'); return;
    }
    if ((id == 'C01' || id == 'C02' || id == 'A03') && !(form.currentState?.validate() ?? false)) return;
    if (id == 'A03') {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('입력 형식을 확인했어요. 실제 계정은 생성하지 않아요.'))); return;
    }
    if (label == '자료 올리기' && preview.sample.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('먼저 내장 샘플을 선택해주세요.'))); return;
    }
    if (label == '후보 추가') {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('후보 B는 전체 UI의 시안 선택 화면에서 확인할 수 있어요.'))); return;
    }
    final route = routeFor(id, label);
    if (route != null) {
      if (['E07', 'E12', 'E15', 'F10', 'F13'].contains(route)) {
        await openUiModal(context, route, true);
      } else { go(route); }
      return;
    }
    if (label.contains('돌아') || label.contains('다시 살펴') || label.contains('아직 받지')) {
      Navigator.of(context).maybePop(); return;
    }
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('UI 예시 화면입니다. 전체 UI 메뉴에서 관련 상태를 확인할 수 있어요.')));
  }

  @override
  Widget build(BuildContext context) {
    final chat = widget.mode == 'chat';
    final nodes = widget.children;
    final progress = nodes.whereType<UiProgress>().toList();
    final rest = chat ? nodes.where((w) => w is! UiProgress).toList() : nodes;
    final body = Form(key: form, child: LayoutBuilder(builder: (context, constraints) {
      final wide = constraints.maxWidth >= 1000;
      final inner = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (chat && progress.isNotEmpty) ...[
          Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Row(children: [
            const Expanded(child: Text('제작 진행', style: TextStyle(fontWeight: FontWeight.bold))),
            TextButton(onPressed: () => setState(() => collapsed = !collapsed), child: Text(collapsed ? '펼치기' : '접기')),
          ])),
          if (!collapsed) ...progress,
        ],
        Expanded(child: ListView(
          controller: scroll,
          padding: const EdgeInsets.all(20),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            if (widget.mode == 'desktop' && !wide) const UiNote('좁은 화면에서는 세로 배치로 전환해요.'),
            if (preview.sample.isNotEmpty && ['E01','F03','F04','F07'].contains(widget.id)) UiNote('선택한 자료: ${preview.sample} · 아직 등록되지 않았어요.'),
            ...rest,
            for (final m in preview.messages['demo'] ?? <PreviewMessage>[])
              if (chat) UiBubble(m.text, mine: m.role == preview.role),
          ],
        )),
        if (widget.action.isNotEmpty)
          Padding(padding: const EdgeInsets.fromLTRB(20, 10, 20, 12), child: UiButton(widget.action, disabled: widget.id == 'B11')),
        if (chat) _composer(),
      ]);
      return Center(child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: wide && widget.mode == 'desktop' ? 1300 : 680), child: inner,
      ));
    }));
    return UiScope(
      state: this,
      child: Scaffold(
        backgroundColor: ivory,
        appBar: AppBar(
          title: Text(chat ? '도토리 공방' : widget.title),
          actions: [
            if (chat) TextButton(onPressed: () => go('D03'), child: const Text('파일함')),
            IconButton(tooltip: '전체 UI 69개', icon: const Icon(Icons.dashboard_outlined), onPressed: () => Navigator.of(context).pushNamed('/catalog')),
          ],
        ),
        body: SafeArea(child: body),
        bottomNavigationBar: ['A04','B01','B02','D01','F01'].contains(widget.id) ? NavigationBar(
          selectedIndex: widget.id == 'B02' ? 1 : ['D01','F01'].contains(widget.id) ? 2 : widget.id == 'A04' ? 3 : 0,
          backgroundColor: ivory,
          onDestinationSelected: (index) => go(['B01','B02',preview.role == '판매자' ? 'F01' : 'D01','A04'][index]),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: '홈'),
            NavigationDestination(icon: Icon(Icons.storefront_outlined), label: '상품'),
            NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: '내 주문'),
            NavigationDestination(icon: Icon(Icons.person_outline), label: '마이'),
          ],
        ) : null,
      ),
    );
  }

  Widget _composer() => SafeArea(top: false, child: Container(
    decoration: const BoxDecoration(color: ivory, border: Border(top: BorderSide(color: line))),
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
    child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
      IconButton(tooltip: '샘플 첨부', icon: const Icon(Icons.add), onPressed: () => act('내장 샘플 선택')),
      Expanded(child: TextField(controller: message, focusNode: focus, minLines: 1, maxLines: 4,
        decoration: const InputDecoration(hintText: '메시지를 입력하세요'))),
      IconButton(tooltip: '메시지 전송', icon: const Icon(Icons.send_outlined), onPressed: () {
        final text = message.text.trim();
        if (text.isEmpty) return;
        preview.update(() => preview.messages.putIfAbsent('demo', () => []).add(PreviewMessage(preview.role, text)));
        message.clear();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (scroll.hasClients) scroll.animateTo(scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 180), curve: Curves.easeOut);
        });
      }),
    ]),
  ));
}

// Assigned by the registry, avoiding a circular dependency between widgets and screens.
Widget Function(String id)? screenFactory;
Future<void> openUiModal(BuildContext context, String id, bool dialog) async {
  final content = screenFactory!(id);
  if (dialog) {
    await showDialog<void>(context: context, builder: (_) => Dialog(
      child: SizedBox(width: 440, height: MediaQuery.of(context).size.height * .78, child: ClipRRect(borderRadius: BorderRadius.circular(16), child: content)),
    ));
  } else {
    await showModalBottomSheet<void>(context: context, isScrollControlled: true, useSafeArea: true,
      builder: (_) => SizedBox(height: MediaQuery.of(context).size.height * .82, child: content));
  }
}

class UiScope extends InheritedWidget {
  final UiPageState state;
  const UiScope({super.key, required this.state, required super.child});
  static UiPageState of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<UiScope>()!.state;
  @override
  bool updateShouldNotify(UiScope oldWidget) => true;
}

class UiStack extends StatelessWidget {
  final List<Widget> children;
  const UiStack(this.children, {super.key});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: children);
}

class UiText extends StatelessWidget {
  final String text;
  final int level;
  const UiText(this.text, {super.key, this.level = 0});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12), child: Text(text,
      style: TextStyle(fontSize: level == 2 ? 23 : level == 3 ? 16 : level == -1 ? 11 : 14,
        fontWeight: level > 0 ? FontWeight.w700 : FontWeight.normal,
        color: level == -1 ? const Color(0xFF87796B) : brown, height: 1.65)),
  );
}

class UiBrand extends StatelessWidget {
  final bool small;
  const UiBrand({super.key, this.small = false});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 20),
    child: Center(child: Image.asset('assets/brand/logo.jpg', width: small ? 180 : 238, fit: BoxFit.contain)));
}

class UiWorkshop extends StatelessWidget {
  const UiWorkshop({super.key});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 20),
    child: ClipRRect(borderRadius: BorderRadius.circular(12),
      child: Image.asset('assets/brand/workshop.jpg', height: 136, width: double.infinity, fit: BoxFit.cover, alignment: const Alignment(0,-.15))));
}

class UiNote extends StatelessWidget {
  final String text;
  const UiNote(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity, margin: const EdgeInsets.only(bottom: 16), padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(10)),
    child: Text(text, style: const TextStyle(fontSize: 12, height: 1.8, color: Color(0xFF596038))));
}

class UiCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const UiCard(this.title, this.children, {super.key});
  @override
  Widget build(BuildContext context) {
    final state = UiScope.of(context);
    final clickableProduct = ['B01','B02'].contains(state.widget.id);
    final child = Container(
      margin: const EdgeInsets.only(bottom: 14), padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFFFFFDF8), border: Border.all(color: line), borderRadius: BorderRadius.circular(13)),
      child: UiStack([
        if (title.isNotEmpty) UiText(state.widget.id == 'C06' && title == '그림 맞춤 도장' ? preview.product : title, level: 3),
        if (['D01','F01'].contains(state.widget.id) && title.startsWith('그림 맞춤')) const UiBadge('새 메시지 1'),
        ...children,
      ]),
    );
    if (!clickableProduct) return child;
    final target = title.startsWith('일반') ? 'B03' : title.startsWith('그림') ? 'B04' : title.startsWith('전체 DIY') ? 'B05' : null;
    return target == null ? child : InkWell(onTap: () => state.go(target), child: child);
  }
}

class UiRow extends StatelessWidget {
  final String label, value;
  const UiRow(this.label, this.value, {super.key});
  @override
  Widget build(BuildContext context) {
    final state = UiScope.of(context);
    String shown = value;
    String shownLabel = label;
    if (['B07','B08','B09','C01','C03'].contains(state.widget.id)) {
      if (['합계','총액','결제 예정 금액'].contains(label)) shown = won(preview.total);
      if (label == '잉크') shown = preview.ink;
      if (label == '그림 맞춤 도장') { shownLabel = preview.product; shown = won(preview.base); }
    }
    if (state.widget.id == 'C06' && label == '모의 결제 금액') shown = won(preview.total);
    if (['E07','D04'].contains(state.widget.id) && label == '자료 ID') shown = 'PROP-002-${preview.candidate}';
    final links = {'내 주문':'D01','역할 전환':'A05','공방 이용 안내':'B06'};
    return InkWell(
      onTap: links.containsKey(label) ? () => state.go(links[label]!) : null,
      child: Container(padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFF0EBE2)))),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Text(shownLabel, style: const TextStyle(fontSize: 12))), const SizedBox(width: 12),
          Flexible(child: Text(shown, textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12))),
        ])),
    );
  }
}

class UiButton extends StatelessWidget {
  final String label;
  final bool secondary, disabled;
  const UiButton(this.label, {super.key, this.secondary = false, this.disabled = false});
  @override
  Widget build(BuildContext context) {
    final state = UiScope.of(context);
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(double.infinity,48)),
      shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
      padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 12, vertical: 12)),
    );
    final callback = disabled ? null : () => state.act(label);
    final display = state.widget.id == 'C03' && label.contains('모의 결제') ? '${won(preview.total)} 모의 결제' : label;
    return Padding(padding: const EdgeInsets.symmetric(vertical: 5), child: secondary
      ? OutlinedButton(style: style, onPressed: callback, child: Text(display, textAlign: TextAlign.center))
      : FilledButton(style: style, onPressed: callback, child: Text(display, textAlign: TextAlign.center)));
  }
}

class UiField extends StatefulWidget {
  final String label, initialValue, error;
  const UiField(this.label, this.initialValue, {super.key, this.error = ''});
  @override
  State<UiField> createState() => _UiFieldState();
}
class _UiFieldState extends State<UiField> {
  late final TextEditingController controller;
  @override
  void initState() { super.initState(); controller = TextEditingController(text: preview.fields[widget.label] ?? widget.initialValue.replaceAll('입력해주세요','')); }
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    final label = widget.label;
    final state = UiScope.of(context);
    final options = label == '잉크' ? ['구매 안 함','구매함 (+2,000원)'] : label == '디자인' ? ['결혼식 식권','선생님 확인','칭찬 1','칭찬 2'] : label == '도안 준비 상태' ? ['도안 있음','추가 커스텀 필요'] : <String>[];
    Widget field;
    if (options.isNotEmpty) {
      final current = label == '잉크' ? preview.ink : label == '디자인' ? preview.design : preview.diy;
      field = DropdownButtonFormField<String>(
        key: ValueKey('${label}_$current'),
        initialValue: options.contains(current) ? current : options.first,
        isExpanded: true,
        decoration: InputDecoration(labelText: label, errorText: widget.error.isEmpty ? null : widget.error),
        items: options.map((x) => DropdownMenuItem(value: x, child: Text(x))).toList(),
        onChanged: (v) { if (v == null) return; preview.update(() { if (label == '잉크') { preview.ink = v; } else if (label == '디자인') { preview.design = v; } else { preview.diy = v; } }); },
      );
    } else {
      field = TextFormField(
        controller: controller,
        obscureText: label.contains('비밀번호'),
        keyboardType: label == '연락처' ? TextInputType.phone : label == '이메일' ? TextInputType.emailAddress : TextInputType.text,
        minLines: label.contains('설명') ? 3 : 1,
        maxLines: label.contains('설명') ? 5 : 1,
        decoration: InputDecoration(labelText: label, errorText: widget.error.isEmpty ? null : widget.error),
        onChanged: (v) { if (!label.contains('비밀번호')) preview.fields[label] = v; },
        validator: (v) {
          if (!['C01','C02','A03'].contains(state.widget.id)) return null;
          if (label == '배송 요청사항' || label == '상세 주소') return null;
          if (v == null || v.trim().isEmpty) return '$label 항목을 입력해주세요.';
          if (label == '연락처' && v.replaceAll(RegExp(r'\D'),'').length < 10) return '연락처 형식을 확인해주세요.';
          if (label == '이메일' && !v.contains('@')) return '이메일 형식을 확인해주세요.';
          if (label == '비밀번호' && v.length < 8) return '8자 이상 입력해주세요.';
          return null;
        },
      );
    }
    return Padding(padding: const EdgeInsets.only(bottom: 16), child: field);
  }
}

class UiTabs extends StatefulWidget {
  final List<String> labels;
  const UiTabs(this.labels, {super.key});
  @override
  State<UiTabs> createState() => _UiTabsState();
}
class _UiTabsState extends State<UiTabs> {
  int selected = 0;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 16), child: SingleChildScrollView(
    scrollDirection: Axis.horizontal, child: Row(children: [
      for (int i=0;i<widget.labels.length;i++) Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(
        selected: selected == i, label: Text(widget.labels[i]),
        onSelected: (_) { setState(() => selected = i); if (widget.labels.contains('실패')) preview.update(() => preview.paymentResult = widget.labels[i]); },
      )),
    ]),
  ));
}

class UiArt extends StatelessWidget {
  final String caption;
  final bool body;
  const UiArt(this.caption, {super.key, this.body = false});
  @override
  Widget build(BuildContext context) {
    final page = UiScope.of(context);
    final candidate = caption.startsWith('A') ? 'A' : caption.startsWith('B') ? 'B' : null;
    final selected = candidate != null && preview.candidate == candidate;
    final selectionScreen = ['E05','E06','E02'].contains(page.widget.id);
    return InkWell(
      onTap: () {
        if (selectionScreen) {
          preview.update(() { if (candidate != null) preview.candidate = candidate; preview.sample = caption; });
        } else if (page.widget.id == 'D04') {
          showDialog<void>(context: context, builder: (dialogContext) => Dialog(child: Column(mainAxisSize: MainAxisSize.min, children: [
            SizedBox(height: 360, child: InteractiveViewer(child: Image.asset('assets/samples/acorn.jpg', fit: BoxFit.contain))),
            TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('닫기')),
          ])));
        } else { page.go('D04'); }
      },
      child: Container(
        width: double.infinity, constraints: const BoxConstraints(minHeight: 145),
        margin: const EdgeInsets.only(bottom: 13), padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: const Color(0xFFF2ECDF), border: Border.all(color: selected ? olive : line, width: selected ? 2 : 1), borderRadius: BorderRadius.circular(10)),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(body ? Icons.inventory_2_outlined : Icons.draw_outlined, size: 48, color: const Color(0xFF8A684A)),
          const SizedBox(height: 12),
          Text(page.widget.id == 'E07' ? '시안 v2 · ${preview.candidate}' : caption, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Color(0xFF87796B))),
          if (selected) const Text('선택됨', style: TextStyle(color: olive, fontSize: 11)),
        ]),
      ),
    );
  }
}

class UiGrid extends StatelessWidget {
  final List<Widget> children;
  const UiGrid(this.children, {super.key});
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
    final columns = constraints.maxWidth >= 250 ? 2 : 1;
    final width = (constraints.maxWidth - 12 * (columns-1))/columns;
    return Wrap(spacing: 12, runSpacing: 0, children: children.map((w) => SizedBox(width: width, child: w)).toList());
  });
}

class UiProgress extends StatefulWidget {
  final List<String> labels;
  final int active;
  const UiProgress(this.labels, this.active, {super.key});
  @override
  State<UiProgress> createState() => _UiProgressState();
}
class _UiProgressState extends State<UiProgress> {
  final controller = ScrollController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.hasClients) controller.jumpTo((widget.active * 78.0 - 80).clamp(0.0, controller.position.maxScrollExtent).toDouble());
    });
  }
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => SizedBox(height: 88, child: ListView.separated(
    controller: controller, padding: const EdgeInsets.symmetric(horizontal: 20), scrollDirection: Axis.horizontal,
    itemCount: widget.labels.length, separatorBuilder: (_, _) => const SizedBox(width: 8),
    itemBuilder: (_, i) => SizedBox(width: 70, child: Column(children: [
      CircleAvatar(radius: 15, backgroundColor: i == widget.active ? olive : soft,
        child: Text(i < widget.active ? '✓' : '${i+1}', style: TextStyle(fontSize: 12, color: i == widget.active ? Colors.white : olive))),
      const SizedBox(height: 8), Text(widget.labels[i], style: const TextStyle(fontSize: 10)),
    ])),
  ));
}

class UiBubble extends StatelessWidget {
  final String text;
  final bool mine;
  const UiBubble(this.text, {super.key, this.mine = false});
  @override
  Widget build(BuildContext context) => Align(alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
    child: Container(constraints: const BoxConstraints(maxWidth: 290), margin: const EdgeInsets.symmetric(vertical: 10), padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: mine ? soft : const Color(0xFFEEE7DA), borderRadius: BorderRadius.circular(13)),
      child: Text(text, style: const TextStyle(fontSize: 12, height: 1.8))));
}

class UiBadge extends StatelessWidget {
  final String text;
  const UiBadge(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Align(alignment: Alignment.centerLeft, child: Container(
    margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(color: soft, borderRadius: BorderRadius.circular(20)),
    child: Text(text, style: const TextStyle(color: olive, fontSize: 11))));
}

class UiCenter extends StatelessWidget {
  final List<Widget> children;
  const UiCenter(this.children, {super.key});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.symmetric(vertical: 45), child: UiStack(children));
}

class UiDesktopColumns extends StatelessWidget {
  final List<Widget> children;
  const UiDesktopColumns(this.children, {super.key});
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
    if (constraints.maxWidth < 940) return UiStack(children);
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (int i=0; i<children.length; i++) Expanded(flex: i == 0 ? 2 : i == 1 ? 4 : 5,
        child: Padding(padding: const EdgeInsets.only(right: 16), child: children[i])),
    ]);
  });
}

class UiSkeleton extends StatelessWidget {
  const UiSkeleton({super.key});
  @override
  Widget build(BuildContext context) => Container(height: 130, margin: const EdgeInsets.only(bottom: 18),
    decoration: BoxDecoration(color: const Color(0xFFEEE9DF), borderRadius: BorderRadius.circular(12)));
}

class UiLoader extends StatelessWidget {
  const UiLoader({super.key});
  @override
  Widget build(BuildContext context) => const Padding(padding: EdgeInsets.all(20), child: Center(child: SizedBox(width: 32, height: 32, child: CircularProgressIndicator(strokeWidth: 3))));
}

String? routeFor(String id, String label) {
  if (id == 'E12' && label == '완성품 확정') return 'E13';
  if (label == '소통방으로 이동' || label == '제작 소통방 열기') return preview.role == '판매자' ? 'F02' : 'E05';
  if (label == '파일함 열기') return 'D03';
  if (label == 'DIY 제작 기준 보기') return 'B06';
  if (label.contains('크게 보기')) return 'D04';
  if (label == '수정 시안 새로 올리기' || label == '수정 시안 등록') return 'F03';
  if (label == '완성품 수정본 등록' || label == '완성품 등록') return 'F07';
  if (label == '발송하기') return 'F10';
  if (label == '완성품 확정') return 'E12';
  if (label == '이 시안으로 확정') return 'E07';
  if (label == '도착 확인') return 'E15';
  if (label == '협의 후 모의 취소') return 'F13';
  if (label == '최신 시안 보기') return 'E05';
  if (label == '대화·자료 보기') return 'D03';
  if (label == '선택 시안 크게 보기') return 'D04';
  if (label == '세트 A 선택') { preview.update(() => preview.candidate = 'A'); return 'E07'; }
  const destinations = {
    'A01':'A02','B07':'C01','B08':'C01','B09':'C01','C01':'C03','C02':'C03',
    'C05':'C03','D04':'E05','E01':'E03','E02':'E01','E03':'E04',
    'E07':'E10','E08':'E05','E09':'E05','E12':'E13','E15':'E16',
    'F02':'F03','F03':'F05','F04':'F05','F07':'F08','F10':'F11',
    'F12':'F02','F13':'G07','G01':'B02','G03':'D01','G04':'E01',
    'G05':'E05','G06':'D01','G09':'E07','G10':'E01','G11':'E05',
  };
  if (label.contains('돌아') || label.contains('다시 살펴') || label.contains('아직 받지')) return null;
  if (id == 'C03') return preview.paymentResult == '성공' ? 'C06' : 'C05';
  if (id == 'C06') return preview.product == '일반 도장' ? 'E17' : 'E01';
  return destinations[id];
}
