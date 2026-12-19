import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Алгоритмы сортировки'),
        centerTitle: true,
        backgroundColor: Colors.lightGreen,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.lightGreen,
                child: const Text(
                  'АЛГОРИТМЫ СОРТИРОВКИ',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: const Column(
                  children: [
                    Text(
                      'Что такое сортировка?',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Сортировка — это процесс упорядочивания элементов '
                          'по определённому признаку. Например, числа можно '
                          'расположить по возрастанию или убыванию.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                'Сравнение алгоритмов сортировки',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: Image.asset(
                  'assets/sorting_complexity.png',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                'Основные алгоритмы',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              const Text(
                '1. Quick Sort — быстрая сортировка. '
                    'Разделяет массив относительно опорного элемента '
                    'и сортирует полученные части.',
                style: TextStyle(fontSize: 16),
              ),
              const Divider(),

              const Text(
                '2. Merge Sort — сортировка слиянием. '
                    'Разделяет массив на части, сортирует их и объединяет '
                    'в один упорядоченный массив.',
                style: TextStyle(fontSize: 16),
              ),
              const Divider(),

              const Text(
                '3. Insertion Sort — сортировка вставками. '
                    'Последовательно вставляет каждый элемент '
                    'на подходящее место.',
                style: TextStyle(fontSize: 16),
              ),
              const Divider(),

              const Text(
                '4. Bubble Sort — сортировка пузырьком. '
                    'Сравнивает соседние элементы и меняет их местами, '
                    'если они стоят в неправильном порядке.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(12),
                color: Colors.black12,
                child: const Row(
                  children: [
                    Icon(Icons.person, size: 32),
                    SizedBox(width: 12),
                    Text(
                      'Шеенко Владимир Александрович\nИКБО-60-23',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
