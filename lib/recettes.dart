class Recette {
  String nom;
  final String image;
  String description;
  List<String> ingredients;
  String etapes;
  double prix;

  Recette({
    required this.nom,
    required this.image,
    required this.description,
    required this.ingredients,
    required this.etapes,
    this.prix = 0,
  });
}

final List<Recette> listeRecettes = [
  Recette(
    nom: 'Pizza',
    image: 'assets/pizza.jpeg',
    description: 'Une délicieuse pizza maison.',
    ingredients: ['Pâte à pizza', 'Sauce tomate', 'Mozzarella', 'Basilic'],
    etapes:
    '1. Étalez la pâte.\n2. Ajoutez la sauce.\n3. Mettez la mozzarella.\n4. Cuisez 20 min à 220°C.',
    prix: 4500,
  ),
  Recette(
    nom: 'Burger',
    image: 'assets/burger.jpeg',
    description: 'Un burger juteux et savoureux.',
    ingredients: ['Pain burger', 'Steak haché', 'Salade', 'Tomate', 'Cheddar'],
    etapes:
    '1. Grillez le steak.\n2. Assemblez les ingrédients.\n3. Servez chaud.',
    prix: 5000,
  ),
  Recette(
    nom: 'Salade',
    image: 'assets/salade.jpeg',
    description: 'Une salade fraîche et légère.',
    ingredients: ['Laitue', 'Tomates', 'Concombre', 'Vinaigrette'],
    etapes:
    '1. Lavez les légumes.\n2. Coupez-les.\n3. Ajoutez la vinaigrette.',
    prix: 3000,
  ),
];