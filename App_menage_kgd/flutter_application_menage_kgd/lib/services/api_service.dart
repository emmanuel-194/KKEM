import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/demande.dart';

class ApiService {
  // Sur le navigateur Web ou simulateur, 'localhost' pointe vers la machine locale.
  static const String baseUrl = 'http://localhost:3000/api';

  // 1. Authentification / Connexion
  static Future<Map<String, dynamic>?> login(
    String email,
    String password,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'mot_de_passe': password}),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      print('Erreur de connexion : $e');
      return null;
    }
  }

  // 2. Envoi d'une demande de ménage
  static Future<bool> envoyerDemande({
    required int utilisateurId,
    required double superficie,
    required String typeMenage,
    required double montantTotal,
    required DateTime dateIntervention,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/demandes'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'utilisateur_id': utilisateurId,
          'superficie': superficie,
          'type_menage': typeMenage,
          'montant_total': montantTotal,
          'date_intervention': dateIntervention.toIso8601String(),
        }),
      );

      return response.statusCode == 201;
    } catch (e) {
      print('Erreur d\'envoi de la demande : $e');
      return false;
    }
  }

  // 3. Récupération des demandes pour la direction
  static Future<List<Demande>> getDemandes() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/demandes'));

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        return body.map((dynamic item) {
          StatutDemande statutEnum;
          switch (item['statut']) {
            case 'VALIDEE':
              statutEnum = StatutDemande.validee;
              break;
            case 'REFUSEE':
              statutEnum = StatutDemande.refusee;
              break;
            case 'TERMINEE':
              statutEnum = StatutDemande.terminee;
              break;
            default:
              statutEnum = StatutDemande.enAttente;
          }

          return Demande(
            id: item['id'].toString(),
            nomClient: '${item['prenom']} ${item['nom']}',
            superficie: (item['superficie'] as num).toDouble(),
            typeMenage: item['type_menage'],
            options: [],
            montantTotal: double.parse(item['montant_total'].toString()),
            dateIntervention: DateTime.parse(item['date_intervention']),
            statut: statutEnum,
          );
        }).toList();
      }
      return [];
    } catch (e) {
      print('Erreur lors de la récupération : $e');
      return [];
    }
  }
}
