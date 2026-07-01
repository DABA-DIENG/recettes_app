import 'package:flutter/material.dart';
import 'recettes.dart';

class DetailRecettePage extends StatelessWidget {
  final Recette recette;

  const DetailRecettePage({super.key, required this.recette});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recette.nom),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Image ──
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                recette.image,
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 220,
                  color: Colors.orange.shade100,
                  child: const Center(
                    child: Icon(Icons.restaurant,
                        size: 80, color: Colors.orange),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── Prix ──
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${recette.prix.toStringAsFixed(0)} FCFA',
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
              ),
            ),
            const SizedBox(height: 12),

            // ── Description ──
            Text(recette.description,
                style: const TextStyle(fontSize: 16, height: 1.5)),
            const SizedBox(height: 20),

            // ── Ingrédients ──
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(children: [
                    Icon(Icons.format_list_bulleted,
                        color: Colors.orange, size: 20),
                    SizedBox(width: 8),
                    Text('Ingrédients',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 10),
                  ...recette.ingredientsList.map(
                        (i) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Row(children: [
                        const Icon(Icons.fiber_manual_record,
                            size: 10, color: Colors.orange),
                        const SizedBox(width: 8),
                        Flexible(
                            child: Text(i,
                                style: const TextStyle(fontSize: 15))),
                      ]),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── Préparation ──
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(children: [
                    Icon(Icons.menu_book, color: Colors.blue, size: 20),
                    SizedBox(width: 8),
                    Text('Préparation',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 10),
                  Text(recette.etapes,
                      style:
                      const TextStyle(fontSize: 15, height: 1.8)),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // ── Bouton Commander ──
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.shopping_cart),
                label: const Text('Commander maintenant',
                    style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content:
                    Text('✅ ${recette.nom} commandé avec succès !'),
                    backgroundColor: Colors.green,
                  ));
                },
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}