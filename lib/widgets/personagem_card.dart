import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/personagem_model.dart';
import '../screens/detail_screen.dart';
import '../utils/app_colors.dart';

class PersonagemCard extends StatelessWidget {
  final Personagem personagem;
  final Function(String) onToggleFavorite;

  const PersonagemCard({
    super.key,
    required this.personagem,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              personagem: personagem,
              onToggleFavorite: onToggleFavorite,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Hero(
                tag: 'imagem-${personagem.nome}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    personagem.imagemPath,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    personagem.nome,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    personagem.titulo,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Icon(
                personagem.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: personagem.isFavorite ? AppColors.primary : Colors.grey[300],
              ),
            ),
          ],
        ),
      ),
    );
  }
}