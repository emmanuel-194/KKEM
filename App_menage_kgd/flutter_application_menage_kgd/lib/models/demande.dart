enum StatutDemande { enAttente, validee, refusee, terminee }

class Demande {
  final String id;
  final String nomClient;
  final double superficie;
  final String typeMenage;
  final List<String> options;
  final double montantTotal;
  final DateTime dateIntervention;
  StatutDemande statut;

  Demande({
    required this.id,
    required this.nomClient,
    required this.superficie,
    required this.typeMenage,
    required this.options,
    required this.montantTotal,
    required this.dateIntervention,
    this.statut = StatutDemande.enAttente,
  });
}
