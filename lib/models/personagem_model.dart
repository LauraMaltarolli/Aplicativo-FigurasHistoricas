// APRIMORAMENTO: Adicionado 'categoria' e 'isFavorite' ao modelo.
class Personagem {
  final String nome;
  final String titulo;
  final String imagemPath;
  final String biografia;
  final String curiosidade;
  final String categoria;
  bool isFavorite;

  Personagem({
    required this.nome,
    required this.titulo,
    required this.imagemPath,
    required this.biografia,
    required this.curiosidade,
    required this.categoria,
    this.isFavorite = false,
  });
}

// Lista de dados agora fica junto do modelo para melhor organização.
// Em um app maior, isso estaria em um arquivo 'data' ou viria de uma API.
final List<Personagem> personagensLista = [
  Personagem(
    nome: 'Albert Einstein',
    titulo: 'Físico teórico',
    imagemPath: 'assets/images/albert_einstein.png',
    biografia: 'Desenvolveu a teoria da relatividade geral, um dos pilares da física moderna.',
    curiosidade: 'Foi oferecido a ele a presidência de Israel em 1952, mas ele recusou.',
    categoria: 'Ciência',
  ),
  Personagem(
    nome: 'Marie Curie',
    titulo: 'Física e química',
    imagemPath: 'assets/images/marie_curie.png',
    biografia: 'Pioneira na pesquisa sobre radioatividade e a primeira mulher a ganhar um Prêmio Nobel.',
    curiosidade: 'Seus cadernos são tão radioativos que só podem ser manuseados com proteção.',
    categoria: 'Ciência',
  ),
  Personagem(
    nome: 'William Shakespeare',
    titulo: 'Poeta e dramaturgo',
    imagemPath: 'assets/images/william_shakespeare.png',
    biografia: 'Considerado o maior escritor da língua inglesa e o maior dramaturgo do mundo.',
    curiosidade: 'Inventou mais de 1.700 palavras que hoje são comuns na língua inglesa.',
    categoria: 'Arte',
  ),
  // Adicione mais personagens para enriquecer o app
];