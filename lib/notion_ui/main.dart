import 'package:flutter/material.dart';
import 'screen_registry.dart';
import 'widgets/ui_kit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DotoriApp());
}

class DotoriApp extends StatelessWidget {
  const DotoriApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 별도 UI 검토 앱에서는 카탈로그 버튼과 기존 경로를 유지합니다.
    uiCatalogEnabled = true;
    return MaterialApp(
      title: '도토리 공방',
      debugShowCheckedModeBanner: false,
      theme: dotoriTheme(),
      initialRoute: '/',
      routes: {
        ...screenBuilders,
        '/': screenBuilders['A01']!,
        '/catalog': (_) => const ScreenCatalog(),
      },
      onGenerateRoute: (settings) => MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => const ScreenCatalog(),
      ),
    );
  }
}

class ScreenCatalog extends StatefulWidget {
  const ScreenCatalog({super.key});
  @override
  State<ScreenCatalog> createState() => _ScreenCatalogState();
}

class _ScreenCatalogState extends State<ScreenCatalog> {
  String search = '';
  @override
  Widget build(BuildContext context) {
    final visible = screenCatalog.where((s) =>
        '${s.id} ${s.title} ${s.group}'.contains(search));
    return Scaffold(
      appBar: AppBar(title: const Text('전체 UI · 69개')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text('UI 검토 모드', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              const Text('화면별 예시 데이터를 확인하는 모드입니다. 실제 주문 저장·제작 상태 연동은 포함하지 않습니다.'),
              const SizedBox(height: 16),
              TextField(
                decoration: const InputDecoration(labelText: '화면 번호·제목 검색', prefixIcon: Icon(Icons.search)),
                onChanged: (value) => setState(() => search = value),
              ),
              const SizedBox(height: 16),
              for (final screen in visible)
                Card(
                  child: ListTile(
                    leading: Text(screen.id, style: const TextStyle(color: olive, fontWeight: FontWeight.bold)),
                    title: Text(screen.title),
                    subtitle: Text('${screen.group}\n${screen.description}'),
                    isThreeLine: true,
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).pushNamed(screen.id),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}