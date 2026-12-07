import 'dart:async';

import 'package:flutter/material.dart';

import '../task.dart';

class LikeButton extends StatefulWidget {
  const LikeButton({super.key});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool liked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => liked = !liked),
      child: AnimatedScale(
        scale: liked ? 1.5 : 1,
        duration: const Duration(milliseconds: 200),
        child: Icon(
          Icons.favorite,
          size: 48,
          color: liked ? Colors.red : Colors.grey,
        ),
      ),
    );
  }
}

class WorkoutTimer extends StatefulWidget {
  const WorkoutTimer({super.key});

  @override
  State<WorkoutTimer> createState() => _WorkoutTimerState();
}

class _WorkoutTimerState extends State<WorkoutTimer> {
  Timer? timer;
  int sec = 0;

  void start() {
    timer ??= Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() => sec++),
    );
  }

  void pause() {
    timer?.cancel();
    timer = null;
  }

  void reset() {
    pause();
    setState(() => sec = 0);
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('$sec', style: const TextStyle(fontSize: 48)),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(onPressed: start, child: const Text('Старт')),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: pause, child: const Text('Пауза')),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: reset, child: const Text('Сброс')),
          ],
        ),
      ],
    );
  }
}

class Accordion extends StatefulWidget {
  final String title;
  final String text;

  const Accordion({super.key, required this.title, required this.text});

  @override
  State<Accordion> createState() => _AccordionState();
}

class _AccordionState extends State<Accordion> {
  bool open = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text(widget.title),
            trailing: Icon(open ? Icons.expand_less : Icons.expand_more),
            onTap: () => setState(() => open = !open),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            child: open
                ? Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(widget.text),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

class PhoneField extends StatefulWidget {
  const PhoneField({super.key});

  @override
  State<PhoneField> createState() => _PhoneFieldState();
}

class _PhoneFieldState extends State<PhoneField> {
  final c = TextEditingController();

  @override
  void initState() {
    super.initState();
    c.addListener(format);
  }

  void format() {
    final d = c.text.replaceAll(RegExp(r'\D'), '');
    var s = '';
    for (var i = 0; i < d.length && i < 10; i++) {
      if (i == 0) s += '(';
      if (i == 3) s += ') ';
      if (i == 6 || i == 8) s += '-';
      s += d[i];
    }
    if (s != c.text) {
      c.value = TextEditingValue(
        text: s,
        selection: TextSelection.collapsed(offset: s.length),
      );
    }
  }

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: TextField(
        controller: c,
        keyboardType: TextInputType.phone,
        decoration: const InputDecoration(prefixText: '+7 '),
      ),
    );
  }
}

class LifecycleDetector extends StatefulWidget {
  const LifecycleDetector({super.key});

  @override
  State<LifecycleDetector> createState() => _LifecycleDetectorState();
}

class _LifecycleDetectorState extends State<LifecycleDetector>
    with WidgetsBindingObserver {
  String s = 'resumed';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    setState(() => s = state.name);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(s, style: const TextStyle(fontSize: 32));
  }
}

class CharCounter extends StatefulWidget {
  const CharCounter({super.key});

  @override
  State<CharCounter> createState() => _CharCounterState();
}

class _CharCounterState extends State<CharCounter> {
  int len = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            maxLength: 200,
            onChanged: (v) => setState(() => len = v.length),
            decoration: const InputDecoration(counterText: ''),
          ),
          Text('Осталось ${200 - len} из 200'),
        ],
      ),
    );
  }
}

class CustomTabs extends StatefulWidget {
  const CustomTabs({super.key});

  @override
  State<CustomTabs> createState() => _CustomTabsState();
}

class _CustomTabsState extends State<CustomTabs> {
  int i = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var k = 0; k < 3; k++)
              TextButton(
                onPressed: () => setState(() => i = k),
                child: Text(
                  'Таб ${k + 1}',
                  style: TextStyle(
                    fontWeight: i == k ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
          ],
        ),
        Text('Содержимое ${i + 1}'),
      ],
    );
  }
}

class VolumeSlider extends StatefulWidget {
  const VolumeSlider({super.key});

  @override
  State<VolumeSlider> createState() => _VolumeSliderState();
}

class _VolumeSliderState extends State<VolumeSlider> {
  double v = 0.5;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: Row(
        children: [
          Icon(
            v == 0
                ? Icons.volume_off
                : v < 0.5
                    ? Icons.volume_down
                    : Icons.volume_up,
          ),
          Expanded(
            child: Slider(value: v, onChanged: (x) => setState(() => v = x)),
          ),
        ],
      ),
    );
  }
}

class PasswordField extends StatefulWidget {
  const PasswordField({super.key});

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool hide = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: TextField(
        obscureText: hide,
        decoration: InputDecoration(
          labelText: 'Пароль',
          suffixIcon: IconButton(
            icon: Icon(hide ? Icons.visibility : Icons.visibility_off),
            onPressed: () => setState(() => hide = !hide),
          ),
        ),
      ),
    );
  }
}

class SmsFields extends StatelessWidget {
  const SmsFields({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 4; i++)
          Padding(
            padding: const EdgeInsets.all(4),
            child: SizedBox(
              width: 48,
              child: TextField(
                maxLength: 1,
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(counterText: ''),
                onChanged: (v) {
                  if (v.isNotEmpty) FocusScope.of(context).nextFocus();
                },
              ),
            ),
          ),
      ],
    );
  }
}

final b2Tasks = <Task>[
  Task('11. Интерактивная кнопка-лайк', () => const LikeButton()),
  Task('12. Секундомер тренировки', () => const WorkoutTimer()),
  Task(
    '13. Аккордеон (сворачиваемый блок)',
    () => const Accordion(title: 'Заголовок', text: 'Скрытый текст блока.'),
  ),
  Task('14. Поле ввода с маской телефона', () => const PhoneField()),
  Task('15. Детектор сворачивания экрана', () => const LifecycleDetector()),
  Task('16. Счетчик символов в реальном времени', () => const CharCounter()),
  Task('17. Динамический переключатель вкладок', () => const CustomTabs()),
  Task('18. Интерактивный ползунок громкости', () => const VolumeSlider()),
  Task('19. Переключатель видимости пароля', () => const PasswordField()),
  Task('20. Автоматический переход фокуса', () => const SmsFields()),
];
