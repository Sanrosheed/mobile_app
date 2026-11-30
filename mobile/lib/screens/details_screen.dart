import 'package:flutter/material.dart';

import '../models/item.dart';
import '../services/api_service.dart';

class DetailsScreen extends StatefulWidget {
  final int id;

  const DetailsScreen({super.key, required this.id});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}



class _DetailsScreenState extends State<DetailsScreen> {
  final ApiService api = ApiService();
  late Future<Item> futureItem;

  @override
  void initState() {
    super.initState();
    futureItem = api.getItem(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resource Details')),
      body: FutureBuilder<Item>(
        future: futureItem,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(snapshot.error.toString(), textAlign: TextAlign.center),
              ),
            );
          }

          final item = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Chip(label: Text(item.category)),
                const SizedBox(height: 16),
                Text(item.description, style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 16),
                Text(
                  'Added: ${item.createdAt.length >= 10 ? item.createdAt.substring(0, 10) : item.createdAt}',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
