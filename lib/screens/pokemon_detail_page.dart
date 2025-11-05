import 'package:flutter/material.dart';
import '../utils.dart';
import '../models/pokemon_detail.dart';

class PokemonDetailPage extends StatefulWidget {
  final String id;

  const PokemonDetailPage({super.key, required this.id});

  @override
  State<PokemonDetailPage> createState() => _PokemonDetailPageState();
}

class _PokemonDetailPageState extends State<PokemonDetailPage> {
  late Future<PokemonDetail> futureDetail;

  @override
  void initState() {
    super.initState();
    futureDetail = fetchPokemonDetail(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokémon Detail')),
      body: FutureBuilder<PokemonDetail>(
        future: futureDetail,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final p = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.network(p.image)),
                const SizedBox(height: 16),
                Text(p.name, style: Theme.of(context).textTheme.headlineSmall),
                Text('HP: ${p.hp}'),
                Text('Rarity: ${p.rarity}'),
                Text('Illustrator: ${p.illustrator}'),
                const SizedBox(height: 12),
                Text(p.description),
                const SizedBox(height: 16),
                Text('Attacks:', style: Theme.of(context).textTheme.titleLarge),
                ...p.attacks.map((a) => ListTile(
                      title: Text(a.name),
                      subtitle: Text(a.effect ?? ''),
                      trailing: Text(a.damage?.toString() ?? ''),
                    )),
              ],
            ),
          );
        },
      ),
    );
  }
}
