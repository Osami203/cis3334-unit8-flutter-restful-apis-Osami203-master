import 'package:flutter/material.dart';
import 'package:flutter_restapi_amples_f25/data_models/anime_facts_model.dart';
import 'package:flutter_restapi_amples_f25/services/anime_service.dart' as anime_services;

class AnimeSection extends StatelessWidget {
  const AnimeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<AnimeFacts>>(
      future: anime_services.fetchAnimeFacts(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting ||
            snap.connectionState == ConnectionState.active) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
        final items = snap.data;
        if (items == null || items.isEmpty) {
          return const Center(child: Text('No anime fact found.'));
        }
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              items.first.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        );
      },
    );
  }
}

