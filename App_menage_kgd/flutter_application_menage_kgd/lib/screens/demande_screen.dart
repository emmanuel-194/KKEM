import 'package:flutter/material.dart';
import '../services/devis_calculator.dart';

class DemandeScreen extends StatefulWidget {
  const DemandeScreen({super.key});

  @override
  State<DemandeScreen> createState() => _DemandeScreenState();
}

class _DemandeScreenState extends State<DemandeScreen> {
  final _formKey = GlobalKey<FormState>();

  double _superficie = 50;
  String _typeNettoyage = 'Ménage Résidentiel';
  final List<String> _optionsSelectionnees = [];
  double _tarifEstime = 0.0;

  @override
  void initState() {
    super.initState();
    _recalculer();
  }

  void _recalculer() {
    setState(() {
      _tarifEstime = DevisCalculator.calculerTarif(
        superficie: _superficie,
        typeNettoyage: _typeNettoyage,
        optionsSelectionnees: _optionsSelectionnees,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ménage KGD - Demande de devis'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '1. Surface du local (m²)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: _superficie,
                      min: 10,
                      max: 500,
                      divisions: 49,
                      label: '${_superficie.round()} m²',
                      onChanged: (value) {
                        setState(() => _superficie = value);
                        _recalculer();
                      },
                    ),
                  ),
                  Text(
                    '${_superficie.round()} m²',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              const Text(
                '2. Type de ménage',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              DropdownButtonFormField<String>(
                initialValue:
                    _typeNettoyage, // Remplace 'value:' par 'initialValue:'
                items: DevisCalculator.typesNettoyage.keys.map((String type) {
                  return DropdownMenuItem<String>(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _typeNettoyage = value);
                    _recalculer();
                  }
                },
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 20),

              const Text(
                '3. Options complémentaires',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              ...DevisCalculator.optionsDisponibles.keys.map((String option) {
                double prix = DevisCalculator.optionsDisponibles[option]!;
                return CheckboxListTile(
                  title: Text('$option (+${prix.toStringAsFixed(2)} \$ CAD)'),
                  value: _optionsSelectionnees.contains(option),
                  onChanged: (bool? checked) {
                    setState(() {
                      if (checked == true) {
                        _optionsSelectionnees.add(option);
                      } else {
                        _optionsSelectionnees.remove(option);
                      }
                    });
                    _recalculer();
                  },
                );
              }),
              const SizedBox(height: 30),

              // Carte d'affichage du tarif estimé
              Card(
                color: Colors.blue.shade50,
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const Text(
                        'Tarif Estimé Instantané',
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${_tarifEstime.toStringAsFixed(2)} \$ CAD',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Demande enregistrée avec succès !'),
                      ),
                    );
                  },
                  child: const Text(
                    'Valider la demande',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
