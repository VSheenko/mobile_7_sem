import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../routes.dart';
import '../widgets/catalog_navigation_bar.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.profile});

  final ProfileData profile;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _selectTab(int index) {
    if (_selectedIndex == index) return;

    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() => _selectedIndex = index);
  }

  Future<void> _openDetail(Algorithm algorithm) async {
    final showProfile = await Navigator.of(context)
        .pushNamed<bool>(Routes.detail, arguments: algorithm);
    if (mounted && showProfile == true) {
      _selectTab(1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _selectedIndex == 0
            ? const Text(
                'Sorting algorithms',
                style: TextStyle(fontFamily: 'AgravePro', fontSize: 24),
              )
            : const Text('Профиль'),
        backgroundColor: _selectedIndex == 0 ? Colors.lightGreen : null,
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _Catalog(onOpenDetail: _openDetail),
          ProfilePage(name: widget.profile.name, email: widget.profile.email),
        ],
      ),
      bottomNavigationBar: CatalogNavigationBar(
        selectedIndex: _selectedIndex,
        onSelected: _selectTab,
      ),
    );
  }
}

class _Catalog extends StatelessWidget {
  const _Catalog({required this.onOpenDetail});

  final ValueChanged<Algorithm> onOpenDetail;

  static const List<Algorithm> algorithms = [
    (
      name: 'Bubble Sort — сортировка пузырьком',
      image: 'assets/images/bubble_sort.png',
      description: 'Сравнивает соседние элементы и меняет их местами, если они стоят в неправильном порядке.',
    ),
    (
      name: 'Selection Sort — сортировка выбором',
      image: 'assets/images/selection_sort.png',
      description: 'Находит минимальный элемент и перемещает его в начало неотсортированной части массива.',
    ),
    (
      name: 'Insertion Sort — сортировка вставками',
      image: 'assets/images/insertion_sort.png',
      description: 'Последовательно вставляет каждый элемент на подходящее место среди уже отсортированных.',
    ),
    (
      name: 'Merge Sort — сортировка слиянием',
      image: 'assets/images/merge_sort.png',
      description: 'Разделяет массив на части, сортирует их и объединяет в один упорядоченный массив.',
    ),
    (
      name: 'Quick Sort — быстрая сортировка',
      image: 'assets/images/quick_sort.png',
      description: 'Разделяет массив относительно опорного элемента и сортирует полученные части.',
    ),
  ];

  static const _heading = TextStyle(fontSize: 20, fontWeight: FontWeight.bold);

  @override
  Widget build(BuildContext context) {
    final desktopOrWeb =
        kIsWeb ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.linux;
    final spacing = desktopOrWeb ? 24.0 : 12.0;
    final twoColumns = MediaQuery.sizeOf(context).width > 600;
    final rowHeight = 32 + 120 * MediaQuery.textScalerOf(context).scale(1);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Что такое сортировка?',
            textAlign: TextAlign.center,
            style: _heading,
          ),
          SizedBox(height: spacing),
          const Text(
            'Сортировка — это процесс упорядочивания элементов по определённому признаку. '
            'Например, числа можно расположить по возрастанию или убыванию.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: spacing),
          SizedBox(
            height: 150,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: algorithms.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final algorithm = algorithms[index];
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    algorithm.image,
                    width: 168,
                    fit: BoxFit.contain,
                    semanticLabel: algorithm.name,
                  ),
                );
              },
            ),
          ),
          SizedBox(height: spacing),
          const Text(
            'Алгоритмы сортировки',
            textAlign: TextAlign.center,
            style: _heading,
          ),
          SizedBox(height: spacing),
          if (twoColumns)
            GridView.builder(
              shrinkWrap: true,
              primary: false,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: spacing,
                crossAxisSpacing: 12,
                mainAxisExtent: rowHeight,
              ),
              itemCount: algorithms.length,
              itemBuilder: _buildAlgorithmCard,
            )
          else
            ListView.separated(
              shrinkWrap: true,
              primary: false,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: algorithms.length,
              separatorBuilder: (context, index) => SizedBox(height: spacing),
              itemBuilder: _buildAlgorithmCard,
            ),
          SizedBox(height: spacing),
          const ListTile(
            leading: Icon(Icons.person, size: 32),
            title: Text('Шеенко Владимир Александрович'),
            subtitle: Text('ИКБО-60-23'),
          ),
        ],
      ),
    );
  }

  Widget _buildAlgorithmCard(BuildContext context, int index) {
    final algorithm = algorithms[index];
    return Card(
      child: ListTile(
        leading: const Icon(Icons.sort),
        title: Text(algorithm.name),
        subtitle: Text(algorithm.description),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => onOpenDetail(algorithm),
      ),
    );
  }
}
