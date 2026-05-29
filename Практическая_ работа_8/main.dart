import 'package:flutter/material.dart';

void main() {
  runApp(const CounterApp());
}

// StatefulWidget используется, когда данные на экране могут изменяться.
class CounterApp extends StatefulWidget {
  const CounterApp({super.key});


  @override
  State<CounterApp> createState() => _CounterAppState();
}

// Класс состояния приложения. Для хранения логики и изменяемых данных.
class _CounterAppState extends State<CounterApp> {
  // Основной счетчик. Начальное значение = 0.
  int _counter = 0;

  // Переменная для хранения предыдущего значения счетчика.
  int _previousCounter = 0;

  // =========================
  // УВЕЛИЧЕНИЕ СЧЕТЧИКА
  // =========================
  void _incrementCounter() {
    // Проверяем: если значение меньше 10, тогда разрешаем увеличение.
    if (_counter < 10) {
      // setState Для обновления экрана при изменении состояния.
      setState(() {
        // Сохраняем старое значение.
        _previousCounter = _counter;
        // Увеличиваем счетчик на 1.
        _counter++;
      });
    }
  }

  // =========================
  // УМЕНЬШЕНИЕ СЧЕТЧИКА
  // =========================
  void _decrementCounter() {
    // Проверяем нижнюю границу. Значение не должно быть меньше -10.
    if (_counter > -10) {
      setState(() {
        // Сохраняем предыдущее значение.
        _previousCounter = _counter;
        // Уменьшаем счетчик.
        _counter--;
      });
    }
  }

  // =========================
  // СБРОС СЧЕТЧИКА
  // =========================
  void _resetCounter() {
    setState(() {
      // Запоминаем текущее значение перед сбросом.
      _previousCounter = _counter;
      // Устанавливаем счетчик в 0.
      _counter = 0;
    });
  }

  // =========================
  // ВЫБОР ЦВЕТА ТЕКСТА
  // =========================
  Color _getCounterColor() {
    // Если число положительное.
    if (_counter > 0) {
      // Возвращаем зеленый цвет.
      return Colors.green;
      // Если число отрицательное.
    } else if (_counter < 0) {
      // Возвращаем красный цвет.
      return Colors.red;
      // Если значение равно 0.
    } else {
      // Возвращаем синий цвет.
      return Colors.blue;
    }
  }

  // =========================
  // ТЕКСТОВОЕ СООБЩЕНИЕ
  // =========================
  String _getMessage() {
    // Сообщение для положительных чисел.
    if (_counter > 0) {
      return "Положительное значение";
      // Сообщение для отрицательных чисел.
    } else if (_counter < 0) {
      return "Отрицательное значение";
      // Сообщение для нуля.
    } else {
      return "Значение равно нулю";
    }
  }

  // =========================
  // МЕТОД BUILD
  // =========================
  // build отвечает за отображение интерфейса. Вызывается всегда после использования setState().
  @override
  Widget build(BuildContext context) {
    // MaterialApp — основной контейнер приложения.
    return MaterialApp(
      // Убираем надпись DEBUG справа сверху. Надоела
      debugShowCheckedModeBanner: false,
      // Scaffold создаёт стандартную структуру экрана.
      home: Scaffold(
        // Верхняя панель приложения.
        appBar: AppBar(
          // Заголовок панели.
          title: const Text("Счетчик Flutter"),
          // Центрируем текст.
          centerTitle: true,
          // Цвет AppBar.
          backgroundColor: Colors.blue,
        ),
        // Основное содержимое экрана.
        body: Center(
          // Center размещает всё по центру.
          child: Column(
            // Выравнивание по центру вертикально.
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // =========================
              // ТЕКУЩЕЕ ЗНАЧЕНИЕ СЧЕТЧИКА
              // =========================
              Text(
                // Отображаем значение переменной.
                '$_counter',
                // Оформление текста.
                style: TextStyle(
                  // Размер шрифта.
                  fontSize: 60,
                  // Жирный текст.
                  fontWeight: FontWeight.bold,
                  // Цвет зависит от значения.
                  color: _getCounterColor(),
                ),
              ),
              // Отступ.
              const SizedBox(height: 10),
              // =========================
              // СООБЩЕНИЕ
              // =========================
              Text(
                // Вызываем функцию сообщения.
                _getMessage(),
                style: const TextStyle(
                  // Размер текста.
                  fontSize: 22,
                ),
              ),
              // Отступ.
              const SizedBox(height: 10),
              // =========================
              // ПРЕДЫДУЩЕЕ ЗНАЧЕНИЕ
              // =========================
              Text(
                // Показываем прошлое значение.
                'Предыдущее значение: $_previousCounter',
                style: const TextStyle(
                  fontSize: 18,
                  // Серый цвет текста.
                  color: Colors.grey,
                ),
              ),
              // Большой отступ.
              const SizedBox(height: 30),
              // =========================
              // КНОПКИ
              // =========================
              Row(
                // Размещаем кнопки по центру.
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // =====================
                  // КНОПКА УМЕНЬШЕНИЯ
                  // =====================
                  ElevatedButton(
                    // При нажатии вызывается функция уменьшения.
                    onPressed: _decrementCounter,
                    // Текст кнопки.
                    child: const Text('-1'),
                  ),
                  // Отступ между кнопками.
                  const SizedBox(width: 15),
                  // =====================
                  // КНОПКА СБРОСА
                  // =====================
                  ElevatedButton(
                    // Вызываем сброс.
                    onPressed: _resetCounter,
                    child: const Text('0'),
                  ),
                  // Отступ.
                  const SizedBox(width: 15),
                  // =====================
                  // КНОПКА УВЕЛИЧЕНИЯ
                  // =====================
                  ElevatedButton(
                    // Вызываем увеличение.
                    onPressed: _incrementCounter,
                    child: const Text('+1'),
                  ),
                ],
              ),
              // Отступ.
              const SizedBox(height: 20),
              // =========================
              // ИНФОРМАЦИЯ О ДИАПАЗОНЕ
              // =========================
              const Text(
                // Подсказка пользователю.
                'Диапазон: от -10 до 10',
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}