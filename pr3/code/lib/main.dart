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

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentImage = 0;

  final List<String> images = [
    'assets/images/bubble_sort.png',
    'assets/images/selection_sort.png',
    'assets/images/insertion_sort.png',
    'assets/images/merge_sort.png',
    'assets/images/quick_sort.png',
  ];

  final List<String> algorithmNames = [
    'Bubble Sort — сортировка пузырьком',
    'Selection Sort — сортировка выбором',
    'Insertion Sort — сортировка вставками',
    'Merge Sort — сортировка слиянием',
    'Quick Sort — быстрая сортировка',
  ];

  final List<String> descriptions = [
    'Сравнивает соседние элементы и меняет их местами, если они стоят в неправильном порядке.',
    'Находит минимальный элемент и перемещает его в начало неотсортированной части массива.',
    'Последовательно вставляет каждый элемент на подходящее место среди уже отсортированных.',
    'Разделяет массив на части, сортирует их и объединяет в один упорядоченный массив.',
    'Разделяет массив относительно опорного элемента и сортирует полученные части.',
  ];

  void nextImage() {
    setState(() {
      currentImage = (currentImage + 1) % images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Sorting algorithms',
          style: TextStyle(
            fontFamily: 'AgravePro',
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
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
                  'algorithms',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'AgravePro',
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
                'Алгоритмы сортировки',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              GestureDetector(
                onTap: nextImage,
                child: Image.asset(
                  images[currentImage],
                  height: 190,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 10),

              Text(
                algorithmNames[currentImage],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              Text(
                descriptions[currentImage],
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 12),

              ElevatedButton(
                onPressed: nextImage,
                child: const Text('Следующее изображение'),
              ),
              const SizedBox(height: 8),

              Text(
                'Изображение ${currentImage + 1} из ${images.length}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.black54),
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
