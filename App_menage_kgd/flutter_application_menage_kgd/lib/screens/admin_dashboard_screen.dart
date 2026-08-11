import 'package:flutter/material.dart';
import '../models/demande.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  // Liste fictive de démonstration
  final List<Demande> _demandes = [
    Demande(
      id: 'DEM-001',
      nomClient: 'Jean Dupont',
      superficie: 120,
      typeMenage: 'Ménage Résidentiel',
      options: ['Nettoyage des vitres'],
      montantTotal: 85.00,
      dateIntervention: DateTime.now().add(const Duration(days: 2)),
    ),
    Demande(
      id: 'DEM-002',
      nomClient: 'Entreprise ABC',
      superficie: 350,
      typeMenage: 'Ménage Commercial',
      options: ['Désinfection complète', 'Dépoussiérage approfondi'],
      montantTotal: 310.00,
      dateIntervention: DateTime.now().add(const Duration(days: 4)),
    ),
  ];

  Color _getStatutColor(StatutDemande statut) {
    switch (statut) {
      case StatutDemande.validee:
        return Colors.green;
      case StatutDemande.refusee:
        return Colors.red;
      case StatutDemande.terminee:
        return Colors.blue;
      case StatutDemande.enAttente:
        return Colors.orange;
    }
  }

  String _getStatutText(StatutDemande statut) {
    switch (statut) {
      case StatutDemande.validee:
        return 'Validée';
      case StatutDemande.refusee:
        return 'Refusée';
      case StatutDemande.terminee:
        return 'Terminée';
      case StatutDemande.enAttente:
        return 'En attente';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Direction - Tableau de bord'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Statistiques rapides
            Row(
              children: [
                Expanded(
                  child: Card(
                    color: Colors.indigo.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          const Text(
                            'Total Demandes',
                            style: TextStyle(color: Colors.black54),
                          ),
                          Text(
                            '${_demandes.length}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.indigo,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Card(
                    color: Colors.orange.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          const Text(
                            'En attente',
                            style: TextStyle(color: Colors.black54),
                          ),
                          Text(
                            '${_demandes.where((d) => d.statut == StatutDemande.enAttente).length}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Demandes reçues',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: _demandes.length,
                itemBuilder: (context, index) {
                  final demande = _demandes[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ListTile(
                      title: Text(
                        '${demande.nomClient} (${demande.typeMenage})',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Surface : ${demande.superficie.round()} m²'),
                          Text('Options : ${demande.options.join(", ")}'),
                          Text(
                            'Montant : ${demande.montantTotal.toStringAsFixed(2)} \$ CAD',
                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Chip(
                            label: Text(
                              _getStatutText(demande.statut),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                            backgroundColor: _getStatutColor(demande.statut),
                          ),
                          if (demande.statut == StatutDemande.enAttente) ...[
                            IconButton(
                              icon: const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                              ),
                              onPressed: () {
                                setState(() {
                                  demande.statut = StatutDemande.validee;
                                });
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.cancel, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  demande.statut = StatutDemande.refusee;
                                });
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
