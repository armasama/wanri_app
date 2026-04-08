class Ingredient {
  final String nom;
  final String quantite;

  Ingredient({
    required this.nom,
    required this.quantite,
  });

//Data transfer object 
  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(
      nom: json['nom'],
      quantite: json['quantite'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'quantite': quantite,
    };
  }
}

class Recette {
  final int id;
  final String titre;
  final String categorie;
  final List<Ingredient> ingredients;
  final List<String> etapes;
  final String tempsPreparation;
  final String tempsCuisson;
  final String image;

  Recette({
    required this.id,
    required this.titre,
    required this.categorie,
    required this.ingredients,
    required this.etapes,
    required this.tempsPreparation,
    required this.tempsCuisson,
    required this.image,
  });

//Data transfer object 
  factory Recette.fromJson(Map<String, dynamic> json) {
    return Recette(
      id: json['id'],
      titre: json['titre'],
      categorie: json['categorie'],
      ingredients: (json['ingredients'] as List)
          .map((e) => Ingredient.fromJson(e))
          .toList(),
      etapes: List<String>.from(json['etapes']),
      tempsPreparation: json['temps_preparation'],
      tempsCuisson: json['temps_cuisson'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titre': titre,
      'categorie': categorie,
      'ingredients': ingredients.map((e) => e.toJson()).toList(),
      'etapes': etapes,
      'temps_preparation': tempsPreparation,
      'temps_cuisson': tempsCuisson,
      'image': image,
    };
  }
}
