class DevisCalculator {
  // Prix de base au m2 (en $ CAD)
  static const double prixParM2 = 0.50; // Ex: 0.50 $ CAD / m2

  // Facteurs selon le type de ménage
  static const Map<String, double> typesNettoyage = {
    'Ménage Résidentiel': 1.0, // Tarif de base
    'Ménage Commercial': 1.4, // Exige équipement et normes pros
    'Ménage Industriel': 2.0, // Entretien lourd / produits spécifiques
  };

  // Options secondaires (Prix forfaitaires en $ CAD)
  static const Map<String, double> optionsDisponibles = {
    'Nettoyage des vitres': 25.0,
    'Repassage': 20.0,
    'Désinfection complète': 50.0,
    'Dépoussiérage approfondi': 15.0,
  };

  /// Calcul du tarif total estimé en $ CAD
  static double calculerTarif({
    required double superficie,
    required String typeNettoyage,
    required List<String> optionsSelectionnees,
  }) {
    if (superficie <= 0) return 0.0;

    double facteurType = typesNettoyage[typeNettoyage] ?? 1.0;

    // Calcul de base : (Superficie * Prix m2) * Facteur type
    double totalBase = (superficie * prixParM2) * facteurType;

    // Ajout des options
    double totalOptions = 0.0;
    for (var option in optionsSelectionnees) {
      if (optionsDisponibles.containsKey(option)) {
        totalOptions += optionsDisponibles[option]!;
      }
    }

    return totalBase + totalOptions;
  }
}
