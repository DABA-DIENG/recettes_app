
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
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 200,
                  color: Colors.orange.shade100,
                  child: const Center(
                    child: Icon(Icons.restaurant, size: 80, color: Colors.orange),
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
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),

            // ── Ingrédients ──
            const Text('Ingrédients :',
                style:
                TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            ...recette.ingredients.map(
                  (i) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    const Icon(Icons.fiber_manual_record,
                        size: 10, color: Colors.orange),
                    const SizedBox(width: 8),
                    Text(i, style: const TextStyle(fontSize: 15)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── Préparation ──
            const Text('Préparation :',
                style:
                TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(recette.etapes,
                style: const TextStyle(fontSize: 15, height: 1.7)),

            const SizedBox(height: 30),

            // ── Bouton Commander ──
            SizedBox(
              width: double.infinity,
              height: 48,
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
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          '✅ ${recette.nom} commandé avec succès !'),
                      backgroundColor: Colors.green,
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