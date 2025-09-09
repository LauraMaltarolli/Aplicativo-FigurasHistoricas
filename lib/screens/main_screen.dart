import 'package:flutter/material.dart';
import '../models/personagem_model.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import '../utils/app_colors.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  late List<Personagem> _personagens;

  @override
  void initState() {
    super.initState();
    _personagens = personagensLista;
  }

  void _toggleFavorite(String nomePersonagem) {
    setState(() {
      final personagem = _personagens.firstWhere((p) => p.nome == nomePersonagem);
      personagem.isFavorite = !personagem.isFavorite;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // A lista de páginas é construída aqui para garantir que os dados mais recentes sejam passados.
    final List<Widget> pages = <Widget>[
      HomeScreen(
        personagens: _personagens,
        onToggleFavorite: _toggleFavorite,
      ),
      FavoritesScreen(
        personagensFavoritos: _personagens.where((p) => p.isFavorite).toList(),
        onToggleFavorite: _toggleFavorite,
      ),
    ];

    return Scaffold(
      body: pages.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Início',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favoritos',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary,
        onTap: _onItemTapped,
      ),
    );
  }
}