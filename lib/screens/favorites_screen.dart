import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/personagem_model.dart';
import '../utils/app_colors.dart';
import '../widgets/personagem_card.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Personagem> personagensFavoritos;
  final Function(String) onToggleFavorite;

  const FavoritesScreen({
    super.key,
    required this.personagensFavoritos,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Meus Favoritos',
          style: GoogleFonts.poppins(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: personagensFavoritos.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.favorite_border,
                    size: 80,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Você ainda não tem favoritos',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: personagensFavoritos.length,
              itemBuilder: (context, index) {
                final personagem = personagensFavoritos[index];
                return PersonagemCard(
                  personagem: personagem,
                  onToggleFavorite: onToggleFavorite,
                );
              },
            ),
    );
  }
}