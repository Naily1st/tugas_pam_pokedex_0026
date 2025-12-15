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
}
 
