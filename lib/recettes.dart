class Recette {
  int? id;
  String nom;
  String description;
  double prix;
  String etapes;
  String image;
  String ingredients;

  Recette({
    this.id,
    required this.nom,
    required this.description,
    required this.prix,
    required this.etapes,
    required this.image,
    this.ingredients = '',
  });

  List<String> get ingredientsList =>
      ingredients.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();

  Map<String, dynamic> toMap() => {
    'id': id,
    'nom': nom,
    'description': description,
    'prix': prix,
    'etapes': etapes,
    'image': image,
    'ingredients': ingredients,
  };

  factory Recette.fromMap(Map<String, dynamic> map) => Recette(
    id: map['id'],
    nom: map['nom'],
    description: map['description'],
    prix: (map['prix'] as num).toDouble(),
    etapes: map['etapes'] ?? '',
    image: map['image'] ?? '',
    ingredients: map['ingredients'] ?? '',
  );
}