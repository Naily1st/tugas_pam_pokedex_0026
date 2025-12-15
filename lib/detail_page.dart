import 'package:flutter/material.dart';
import 'package:pokemon_app/model/pokemon.dart';
import 'package:pokemon_app/shared/widget/pokemon_card_widget.dart';

class DetailPage extends StatefulWidget {
  final Pokemon pokemon;

  const DetailPage({Key? key, required this.pokemon}) : super(key: key);

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final pokemon = widget.pokemon;

    return Scaffold(
      backgroundColor: const Color(0xFFE9F2F1),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(pokemon),
              const SizedBox(height: 24),
              _pokemonImageCard(pokemon),
              const SizedBox(height: 24),
              _tabMenu(),
              const SizedBox(height: 16),
              _tabContent(pokemon),
            ],
          ),
        ),
      ),
    );
  }

  // ================= HEADER =================
  Widget _header(Pokemon pokemon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        Column(
          children: [
            Text(
              pokemon.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E3A59),
              ),
            ),
            Text(
              '#${pokemon.id.toString().padLeft(3, '0')}',
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
        const SizedBox(width: 40),
      ],
    );
  }

  // ================= CARD IMAGE =================
  Widget _pokemonImageCard(Pokemon pokemon) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFCFE6E3),
        borderRadius: BorderRadius.circular(24),
      ),
      child: AspectRatio(
        aspectRatio: 1,
        child: Center(
          child: PokemonCardWidget(
            imageUrl: pokemon.imageUrl,
            type: pokemon.type,
            showType: false,
          ),
        ),
      ),
    );
  }

  // ================= TAB MENU =================
  Widget _tabMenu() {
    final tabs = ['Forms', 'Detail', 'Types', 'Stats', 'Weak'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(tabs.length, (index) {
        final isActive = selectedTab == index;
        return GestureDetector(
          onTap: () => setState(() => selectedTab = index),
          child: Text(
            tabs[index],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isActive ? Colors.black : Colors.grey,
            ),
          ),
        );
      }),
    );
  }

  // ================= TAB CONTENT =================
  Widget _tabContent(Pokemon pokemon) {
    return IndexedStack(
      index: selectedTab,
      children: [
        _formsTab(pokemon),
        _detailTab(pokemon),
        _typesTab(pokemon),
        _statsTab(),
        _weaknessTab(),
      ],
    );
  }

  // ================= FORMS TAB =================
  Widget _formsTab(Pokemon pokemon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        SizedBox(
          height: 90,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 3,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, __) {
              return Container(
                width: 90,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Image.network(pokemon.imageUrl),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Mega Evolution',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          'In order to support its flower, which has grown larger due to Mega Evolution, '
          'its back and legs have become stronger.',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  // ================= DETAIL TAB =================
  Widget _detailTab(Pokemon pokemon) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Text(
        '${pokemon.name} is a ${pokemon.type}-type Pokémon.',
        style: const TextStyle(color: Colors.grey),
      ),
    );
  }

  // ================= TYPES TAB (TENGAH) =================
  Widget _typesTab(Pokemon pokemon) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.green.shade200,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            pokemon.type,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  // ================= STATS TAB =================
  Widget _statsTab() {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        children: const [
          _StatRow(label: 'HP', value: 80, max: 100),
          _StatRow(label: 'ATK', value: 82, max: 100),
          _StatRow(label: 'DEF', value: 83, max: 100),
          _StatRow(label: 'SPD', value: 60, max: 100),
        ],
      ),
    );
  }

  // ================= WEAKNESS TAB (KOTAK) =================
  Widget _weaknessTab() {
    final weaknesses = ['Fire', 'Ice', 'Flying', 'Poison'];

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: weaknesses.map((type) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.red.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              type,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ================= STAT ROW =================
class _StatRow extends StatelessWidget {
  final String label;
  final int value;
  final int max;

  const _StatRow({
    required this.label,
    required this.value,
    required this.max,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(width: 40, child: Text(label)),
          Expanded(
            child: LinearProgressIndicator(
              value: value / max,
            ),
          ),
          const SizedBox(width: 8),
          Text(value.toString()),
        ],
      ),
    );
  }
}
