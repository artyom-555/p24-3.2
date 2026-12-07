import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'tasks/t1.dart';
import 'tasks/t2.dart';
import 'tasks/t3.dart';
import 'tasks/t4.dart';
import 'tasks/t5.dart';
import 'tasks/b1.dart';
import 'tasks/b2.dart';
import 'tasks/b3.dart';
import 'tasks/b4.dart';
import 'tasks/b5.dart';
import 'u.dart';

final tasks = <(String, Widget Function(BuildContext))>[
  ('1.1 Иерархия плотностей', (c) => a11(c)),
  ('1.2 Какой файл загружен', (c) => a12(c)),
  ('1.3 cacheWidth и память', (c) => a13(c)),
  ('1.4 Овальный аватар', (c) => a14(c)),
  ('1.5 errorBuilder', (c) => a15(c)),
  ('2.1 SVG-иконка', (c) => a21(c)),
  ('2.2 Перекраска SVG', (c) => a22(c)),
  ('2.3 Lottie спиннер', (c) => a23(c)),
  ('2.4 Lottie по тапу', (c) => a24(c)),
  ('2.5 Lottie и Slider', (c) => a25(c)),
  ('3.1 Семейство шрифтов', (c) => a31(c)),
  ('3.2 Шрифт иконок', (c) => a32(c)),
  ('3.3 Font Fallback', (c) => a33(c)),
  ('3.4 Смена шрифта', (c) => a34(c)),
  ('3.5 Табличные цифры', (c) => a35(c)),
  ('4.1 Политика конфиденциальности', (c) => a41(c)),
  ('4.2 Регионы и города', (c) => a42(c)),
  ('4.3 Копия базы SQLite', (c) => a43(c)),
  ('4.4 DefaultAssetBundle', (c) => a44(c)),
  ('4.5 Размер аудиофайла', (c) => a45(c)),
  ('5.1 FlutterGen', (c) => a51(c)),
  ('5.2 precacheImage', (c) => const A52()),
  ('5.3 Предзагрузка SVG', (c) => a53(c)),
  ('5.4 build.yaml', (c) => a54(c)),
  ('5.5 Несуществующий путь', (c) => a55(c)),
  ('Б1.1 Адаптивный баннер', (c) => b01(c)),
  ('Б1.2 Сетка с cacheHeight', (c) => b02(c)),
  ('Б1.3 BlurHash плейсхолдер', (c) => b03(c)),
  ('Б1.4 Аватар с границей', (c) => b04(c)),
  ('Б1.5 Фоновый паттерн', (c) => b05(c)),
  ('Б1.6 WebP', (c) => b06(c)),
  ('Б1.7 Логотип для тёмной темы', (c) => b07(c)),
  ('Б1.8 Параллакс', (c) => b08(c)),
  ('Б1.9 До/После', (c) => b09(c)),
  ('Б1.10 Кэш-менеджер', (c) => b10(c)),
  ('Б2.11 SVG карта зала', (c) => b11(c)),
  ('Б2.12 Статус доставки Lottie', (c) => b12(c)),
  ('Б2.13 Таббар с Lottie', (c) => b13(c)),
  ('Б2.14 Конфетти', (c) => b14(c)),
  ('Б2.15 Цвет в Lottie', (c) => b15(c)),
  ('Б2.16 SVG график', (c) => b16(c)),
  ('Б2.17 Onboarding Lottie', (c) => b17(c)),
  ('Б2.18 SVG бейджи', (c) => b18(c)),
  ('Б2.19 Кнопка со спиннером', (c) => b19(c)),
  ('Б2.20 100 SVG в списке', (c) => b20(c)),
  ('Б3.21 Масштаб шрифта', (c) => b21(c)),
  ('Б3.22 Таймер', (c) => b22(c)),
  ('Б3.23 Буквица', (c) => b23(c)),
  ('Б3.24 Пак иконок', (c) => b24(c)),
  ('Б3.25 Двуязычный шрифт', (c) => b25(c)),
  ('Б3.26 Градиент на тексте', (c) => b26(c)),
  ('Б3.27 Трекинг', (c) => b27(c)),
  ('Б3.28 Русский и греческий', (c) => b28(c)),
  ('Б3.29 Локальный Google Font', (c) => b29(c)),
  ('Б3.30 Селектор шрифтов', (c) => b30(c)),
  ('Б4.31 Каталог стран', (c) => b31(c)),
  ('Б4.32 Города России', (c) => b32(c)),
  ('Б4.33 Конфиг темы', (c) => b33(c)),
  ('Б4.34 FAQ', (c) => b34(c)),
  ('Б4.35 ПДД', (c) => b35(c)),
  ('Б4.36 Markdown', (c) => b36(c)),
  ('Б4.37 Публичный ключ', (c) => b37(c)),
  ('Б4.38 Тест JSON', (c) => b38(c)),
  ('Б4.39 Фейковый API', (c) => b39(c)),
  ('Б4.40 Распаковка ZIP', (c) => b40(c)),
  ('Б5.41 Полный FlutterGen', (c) => b41(c)),
  ('Б5.42 Профилирование памяти', (c) => b42(c)),
  ('Б5.43 Очистка кэша', (c) => const B43()),
  ('Б5.44 Сплэш с прогревом', (c) => const B44()),
  ('Б5.45 Модуль shared_ui', (c) => b45(c)),
  ('Б5.46 Контроль размера', (c) => b46(c)),
  ('Б5.47 cacheWidth от экрана', (c) => b47(c)),
  ('Б5.48 Слабые устройства', (c) => b48(c)),
  ('Б5.49 SVG в CustomPainter', (c) => b49(c)),
  ('Б5.50 Итоговый аудит', (c) => b50(c)),
];

void main() => runApp(ChangeNotifierProvider(create: (_) => FontModel(), child: const App()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext c) => ValueListenableBuilder<ThemeMode>(
        valueListenable: themeMode,
        builder: (c, m, _) => MaterialApp(
          themeMode: m,
          theme: ThemeData(useMaterial3: true, fontFamily: c.watch<FontModel>().f),
          darkTheme: ThemeData(brightness: Brightness.dark, useMaterial3: true, fontFamily: c.watch<FontModel>().f),
          home: const Home(),
        ),
      );
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _H();
}

class _H extends State<Home> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    CacheService.i.warm(context);
  }

  @override
  Widget build(BuildContext c) => Scaffold(
        appBar: AppBar(title: const Text('tusk12')),
        body: ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (c, i) => ListTile(
            title: Text(tasks[i].$1),
            onTap: () => Navigator.push(c, MaterialPageRoute(builder: (c) => Scaffold(appBar: AppBar(title: Text(tasks[i].$1)), body: Center(child: tasks[i].$2(c))))),
          ),
        ),
      );
}
