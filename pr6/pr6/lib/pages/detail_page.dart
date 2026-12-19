import 'package:material_ui/material_ui.dart';

import '../routes.dart';
import '../widgets/catalog_navigation_bar.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.algorithm});

  final Algorithm algorithm;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(algorithm.name),
        backgroundColor: Colors.lightGreen,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    algorithm.image,
                    height: 210,
                    fit: BoxFit.contain,
                    semanticLabel: algorithm.name,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  algorithm.description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CatalogNavigationBar(
        selectedIndex: 0,
        onSelected: (index) => Navigator.pop(context, index == 1),
      ),
    );
  }
}
