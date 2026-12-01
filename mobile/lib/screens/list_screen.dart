import 'package:flutter/material.dart';

import '../models/item.dart';
import '../services/api_service.dart';
import '../utils/app_style.dart';
import '../widgets/common_widgets.dart';
import 'add_item_screen.dart';
import 'details_screen.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final ApiService api = ApiService();
  late Future<List<Item>> futureItems;
  String query = '';

  @override
  void initState() {
    super.initState();
    futureItems = api.getItems();
  }

  void reload() {
    setState(() {
      futureItems = api.getItems();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: textDark,
        title: const Text(
          'All Resources',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add'),
        onPressed: () async {
          final added = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddItemScreen()),
          );
          if (added == true) reload();
        },
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: TextField(
              decoration: appInput(
                hint: 'Search by title or category',
                icon: Icons.search_rounded,
              ),
              onChanged: (value) {
                setState(() => query = value.trim().toLowerCase());
              },
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Item>>(
              future: futureItems,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: primaryColor),
                  );
                }

                if (snapshot.hasError) {
                  return ErrorView(
                    message: snapshot.error.toString(),
                    onRetry: reload,
                  );
                }

                final items = snapshot.data ?? [];

                if (items.isEmpty) {
                  return const EmptyView(
                    icon: Icons.inbox_rounded,
                    title: 'No resources yet',
                    subtitle: 'Tap the Add button to share your first one.',
                  );
                }

                final filtered = items.where((item) {
                  return item.title.toLowerCase().contains(query) ||
                      item.category.toLowerCase().contains(query);
                }).toList();

                if (filtered.isEmpty) {
                  return const EmptyView(
                    icon: Icons.search_off_rounded,
                    title: 'No matches',
                    subtitle: 'Try searching with a different word.',
                  );
                }

                return RefreshIndicator(
                  color: primaryColor,
                  onRefresh: () async {
                    reload();
                    try {
                      await futureItems;
                    } catch (_) {}
                  },
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return ResourceCard(
                        item: item,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailsScreen(id: item.id),
                            ),
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}