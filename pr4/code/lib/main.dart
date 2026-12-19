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

  static const List<String> images = [
    'assets/images/bubble_sort.png',
    'assets/images/selection_sort.png',
    'assets/images/insertion_sort.png',
    'assets/images/merge_sort.png',
    'assets/images/quick_sort.png',
  ];

  static const List<String> algorithmNames = [
    'Bubble Sort — сортировка пузырьком',
    'Selection Sort — сортировка выбором',
    'Insertion Sort — сортировка вставками',
    'Merge Sort — сортировка слиянием',
    'Quick Sort — быстрая сортировка',
  ];

  static const List<String> descriptions = [
    'Сравнивает соседние элементы и меняет их местами, если они стоят в неправильном порядке.',
    'Находит минимальный элемент и перемещает его в начало неотсортированной части массива.',
    'Последовательно вставляет каждый элемент на подходящее место среди уже отсортированных.',
    'Разделяет массив на части, сортирует их и объединяет в один упорядоченный массив.',
    'Разделяет массив относительно опорного элемента и сортирует полученные части.',
  ];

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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildIntroduction(),
              Expanded(child: _buildAlgorithmList()),
              _buildAuthor(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAlgorithmList() {
    return ListView.builder(
      itemCount: algorithmNames.length,
      itemBuilder: (context, index) {
        final name = algorithmNames[index];
        return Card(
          child: ListTile(
            leading: const Icon(Icons.sort),
            title: Text(name),
            subtitle: Text(descriptions[index]),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              final messenger = ScaffoldMessenger.of(context);
              messenger
                ..clearSnackBars()
                ..showSnackBar(SnackBar(content: Text(name)));
            },
          ),
        );
      },
    );
  }

  Widget _buildIntroduction() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Что такое сортировка?',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        const Text(
          'Сортировка — это процесс упорядочивания элементов '
              'по определённому признаку. Например, числа можно '
              'расположить по возрастанию или убыванию.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 150,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: ColoredBox(
                  color: Colors.white,
                  child: Image.asset(
                    images[index],
                    width: 168,
                    height: 150,
                    fit: BoxFit.contain,
                    semanticLabel: algorithmNames[index],
                    errorBuilder: (context, error, stackTrace) {
                      return SizedBox(
                        width: 168,
                        height: 150,
                        child: Center(
                          child: Text(
                            'Изображение недоступно',
                            textAlign: TextAlign.center,
                            semanticsLabel:
                            'Изображение недоступно. ${algorithmNames[index]}',
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Алгоритмы сортировки',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildAuthor() {
    return const Padding(
      padding: EdgeInsets.only(top: 16),
      child: ListTile(
        leading: Icon(Icons.person, size: 32),
        title: Text('Шеенко Владимир Александрович'),
        subtitle: Text('ИКБО-60-23'),
      ),
    );
  }
}
