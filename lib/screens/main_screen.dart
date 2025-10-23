import 'package:flutter/material.dart';
import '../models/personagem_model.dart';
import 'contact_screen.dart'; // 1. Importe a nova tela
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
    // A lista de páginas agora inclui a tela de contato
    final List<Widget> pages = <Widget>[
      HomeScreen(
        personagens: _personagens,
        onToggleFavorite: _toggleFavorite,
      ),
      FavoritesScreen(
        personagensFavoritos: _personagens.where((p) => p.isFavorite).toList(),
        onToggleFavorite: _toggleFavorite,
      ),
      // 2. Adicione a ContactScreen à lista
      const ContactScreen(),
    ];

    return Scaffold(
      body: pages.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        // 3. Adicione o novo item à barra de navegação
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Início',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favoritos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_mail),
            label: 'Contato',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primary,
        onTap: _onItemTapped,
      ),
    );
  }
}