import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/personagem_model.dart';
import '../utils/app_colors.dart';
import '../widgets/personagem_card.dart';

class HomeScreen extends StatefulWidget {
  final List<Personagem> personagens;
  final Function(String) onToggleFavorite;

  const HomeScreen({
    super.key,
    required this.personagens,
    required this.onToggleFavorite,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Personagem> _personagensFiltrados;
  final TextEditingController _searchController = TextEditingController();
  String _categoriaSelecionada = 'Todos';

  @override
  void initState() {
    super.initState();
    _filtrarPersonagens(); // Filtra a lista inicial
    _searchController.addListener(_filtrarPersonagens);
  }
  
  @override
  void didUpdateWidget(covariant HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Garante que a tela se atualize se o estado de favoritos mudar em outra tela
    if (widget.personagens != oldWidget.personagens) {
      _filtrarPersonagens();
    }
  }

  void _filtrarPersonagens() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _personagensFiltrados = widget.personagens.where((p) {
        final matchQuery = p.nome.toLowerCase().contains(query);
        final matchCategoria = _categoriaSelecionada == 'Todos' || p.categoria == _categoriaSelecionada;
        return matchQuery && matchCategoria;
      }).toList();
    });
  }
  
  void _selecionarCategoria(String categoria) {
    setState(() {
      _categoriaSelecionada = categoria;
      _filtrarPersonagens();
    });
  }

  @override
  Widget build(BuildContext context) {
    final categorias = ['Todos', ...widget.personagens.map((p) => p.categoria).toSet().toList()];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Figuras Históricas',
          style: GoogleFonts.poppins(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar personagem...',
                prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categorias.length,
              itemBuilder: (context, index) {
                final categoria = categorias[index];
                final isSelected = categoria == _categoriaSelecionada;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(categoria),
                    selected: isSelected,
                    onSelected: (selected) => _selecionarCategoria(categoria),
                    backgroundColor: Colors.white,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.textPrimary, fontWeight: FontWeight.w600),
                    shape: StadiumBorder(side: BorderSide(color: isSelected ? AppColors.primary : Colors.grey[300]!)),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _personagensFiltrados.length,
              itemBuilder: (context, index) {
                final personagem = _personagensFiltrados[index];
                return PersonagemCard(
                  personagem: personagem,
                  onToggleFavorite: widget.onToggleFavorite,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}