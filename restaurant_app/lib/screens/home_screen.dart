import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/menu_provider.dart';
import '../widgets/category_tab.dart';
import '../widgets/menu_grid.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<MenuProvider>().loadCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurant Menu'),
        elevation: 2,
      ),
      body: Consumer<MenuProvider>(
        builder: (context, menuProvider, child) {
          if (menuProvider.isLoading && menuProvider.categories.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (menuProvider.error != null) {
            return Center(
              child: Text('Error: ${menuProvider.error}'),
            );
          }

          return Column(
            children: [
              CategoryTab(categories: menuProvider.categories),
              Expanded(
                child: MenuGrid(
                  items: menuProvider.selectedCategoryId != null
                      ? menuProvider
                          .getMenuItemsForCategory(
                              menuProvider.selectedCategoryId!)
                      : [],
                  isLoading: menuProvider.isLoading,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
