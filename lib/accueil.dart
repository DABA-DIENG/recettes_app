import 'package:flutter/material.dart';
import 'recettes.dart';
import 'database.helper.dart';
import 'detail.recettes.dart';

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  final _db = DatabaseHelper();
  List<Recette> recettes = [];

  @override
  void initState() {
    super.initState();
    _chargerRecettes();
  }

  Future<void> _chargerRecettes() async {
    final data = await _db.getAllRecettes();
    setState(() => recettes = data);
  }


  void _voirDetail(Recette recette) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailRecettePage(recette: recette)),
    );
  }


  void _commander(Recette recette) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(children: [
          const Icon(Icons.shopping_cart, color: Colors.green),
          const SizedBox(width: 8),
          Flexible(child: Text('Commander ${recette.nom}')),
        ]),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Article : ${recette.nom}',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(
              'Prix : ${recette.prix.toStringAsFixed(0)} FCFA',
              style: const TextStyle(
                  color: Colors.green,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
            const Divider(height: 20),
            const Text('Voulez-vous confirmer cette commande ?'),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler')),
          ElevatedButton.icon(
            icon: const Icon(Icons.check),
            label: const Text('Confirmer'),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, foregroundColor: Colors.white),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text('✅ ${recette.nom} commandé avec succès !'),
                backgroundColor: Colors.green,
              ));
            },
          ),
        ],
      ),
    );
  }


  void _ajouter() {
    final nomCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final prixCtrl = TextEditingController();
    final etapesCtrl = TextEditingController();
    final ingredientsCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(children: [
          Icon(Icons.add_circle, color: Colors.orange),
          SizedBox(width: 8),
          Text('Nouvelle recette'),
        ]),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            _champ(nomCtrl, 'Nom de la recette', Icons.restaurant_menu),
            const SizedBox(height: 10),
            _champ(descCtrl, 'Description', Icons.description, lines: 2),
            const SizedBox(height: 10),
            _champ(prixCtrl, 'Prix (FCFA)', Icons.attach_money, numeric: true),
            const SizedBox(height: 10),
            _champ(ingredientsCtrl, 'Ingrédients (séparés par virgule)',
                Icons.format_list_bulleted, lines: 2),
            const SizedBox(height: 10),
            _champ(etapesCtrl, 'Étapes de préparation', Icons.list_alt, lines: 3),
          ]),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),(-)
              child: const Text('Annuler')),
          ElevatedButton.icon(
            icon: const Icon(Icons.save),
            label: const Text('Ajouter'),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, foregroundColor: Colors.white),
            onPressed: () async {
              if (nomCtrl.text.trim().isEmpty) return;
              final nouvelle = Recette(
                nom: nomCtrl.text.trim(),
                description: descCtrl.text.trim(),
                prix: double.tryParse(prixCtrl.text.trim()) ?? 0,
                etapes: etapesCtrl.text.trim(),
                image: 'assets/burger.jpeg', // image par défaut
                ingredients: ingredientsCtrl.text.trim(),
              );
              await _db.insertRecette(nouvelle);
              await _chargerRecettes();
              if (mounted) Navigator.pop(context);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text('✅ Recette ajoutée avec succès !'),
                  backgroundColor: Colors.orange,
                ));
              }
            },
          ),
        ],
      ),
    );
  }


  void _modifier(Recette recette) {
    final nomCtrl = TextEditingController(text: recette.nom);
    final descCtrl = TextEditingController(text: recette.description);
    final prixCtrl = TextEditingController(text: recette.prix.toStringAsFixed(0));
    final etapesCtrl = TextEditingController(text: recette.etapes);
    final ingredientsCtrl = TextEditingController(text: recette.ingredients);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Modifier la recette'),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            _champ(nomCtrl, 'Nom de la recette', Icons.restaurant_menu),
            const SizedBox(height: 10),
            _champ(descCtrl, 'Description', Icons.description, lines: 2),
            const SizedBox(height: 10),
            _champ(prixCtrl, 'Prix (FCFA)', Icons.attach_money, numeric: true),
            const SizedBox(height: 10),
            _champ(ingredientsCtrl, 'Ingrédients (séparés par virgule)',
                Icons.format_list_bulleted, lines: 2),
            const SizedBox(height: 10),
            _champ(etapesCtrl, 'Étapes de préparation', Icons.list_alt, lines: 3),
          ]),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler')),
          ElevatedButton.icon(
            icon: const Icon(Icons.save),
            label: const Text('Enregistrer'),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, foregroundColor: Colors.white),
            onPressed: () async {
              recette.nom = nomCtrl.text.trim();
              recette.description = descCtrl.text.trim();
              recette.prix = double.tryParse(prixCtrl.text.trim()) ?? recette.prix;
              recette.etapes = etapesCtrl.text.trim();
              recette.ingredients = ingredientsCtrl.text.trim();

              await _db.updateRecette(recette);
              await _chargerRecettes();
              if (mounted) Navigator.pop(context);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text('✏️ Recette modifiée avec succès'),
                  backgroundColor: Colors.orange,
                ));
              }
            },
          ),
        ],
      ),
    );
  }


  void _supprimer(Recette recette) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(children: [
          Icon(Icons.warning_amber, color: Colors.red),
          SizedBox(width: 8),
          Text('Supprimer'),
        ]),
        content: Text('Voulez-vous vraiment supprimer « ${recette.nom} » ?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler')),
          ElevatedButton.icon(
            icon: const Icon(Icons.delete),
            label: const Text('Supprimer'),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red, foregroundColor: Colors.white),
            onPressed: () async {
              await _db.deleteRecette(recette.id!);
              await _chargerRecettes();
              if (mounted) Navigator.pop(context);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text('🗑️ ${recette.nom} supprimé'),
                  backgroundColor: Colors.red,
                ));
              }
            },
          ),
        ],
      ),
    );
  }


  Widget _champ(TextEditingController ctrl, String label, IconData icon,
      {int lines = 1, bool numeric = false}) {
    return TextField(
      controller: ctrl,
      maxLines: lines,
      keyboardType: numeric ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        alignLabelWithHint: lines > 1,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des recettes',
            style:
            TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _ajouter,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
      body: recettes.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.no_food, size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text('Aucune recette disponible',
                style: TextStyle(fontSize: 18, color: Colors.grey)),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.only(
            left: 0, right: 0, top: 8, bottom: 80),
        itemCount: recettes.length,
        itemBuilder: (context, index) {
          final recette = recettes[index];
          return Card(
            margin: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 6),
            elevation: 3,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: Column(children: [
              ListTile(
                contentPadding:
                const EdgeInsets.fromLTRB(12, 8, 12, 0),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    recette.image,
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 64,
                      height: 64,
                      color: Colors.orange.shade100,
                      child: const Icon(Icons.restaurant,
                          color: Colors.orange),
                    ),
                  ),
                ),
                title: Text(recette.nom,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 2),
                    Text(recette.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12)),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.green.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${recette.prix.toStringAsFixed(0)} FCFA',
                        style: TextStyle(
                            color: Colors.green.shade800,
                            fontSize: 12,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 8, 10),
                child: Row(children: [
                  _bouton('Détail', Icons.info_outline, Colors.blue,
                          () => _voirDetail(recette)),
                  const SizedBox(width: 6),
                  _bouton('Commande', Icons.shopping_cart,
                      Colors.green, () => _commander(recette)),
                  const SizedBox(width: 6),
                  _bouton('Modifier', Icons.edit, Colors.orange,
                          () => _modifier(recette)),
                  const SizedBox(width: 6),
                  _bouton('Supprimer', Icons.delete, Colors.red,
                          () => _supprimer(recette)),
                ]),
              ),
            ]),
          );
        },
      ),
    );
  }

  Widget _bouton(
      String label, IconData icon, Color couleur, VoidCallback onPressed) {
    return Expanded(
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: couleur,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 7),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8)),
          minimumSize: const Size(0, 38),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 17),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(
                  fontSize: 10, fontWeight: FontWeight.w600)),
        ]),
      ),
    );
  }
}