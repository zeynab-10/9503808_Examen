import 'package:examen_semestre_1/calculsnotes.dart';
import 'package:examen_semestre_1/infosutilisateur.dart';
import 'package:flutter/material.dart';

class Gestionutilisateurliste extends StatefulWidget {
  const Gestionutilisateurliste({super.key});

  @override
  State<Gestionutilisateurliste> createState() => _GestionutilisateurlisteState();
}

class _GestionutilisateurlisteState extends State<Gestionutilisateurliste> {
  List<Infos> listeUtilisateurs = [
    Infos("Djeneba", "Konate", "3ii", 12),
    Infos("Fatoumata", "Djire", "3ii", 13),
    Infos("OUsmane", "Koita", "3ii", 14),
    Infos("Moulaye", "Traore", "3ii", 15),
    Infos("Dramera", "Cisse", "3ii", 16),
    Infos("Boubacar", "Toure", "3ii", 17),
    Infos("Diami", "Koita", "3ii", 9),
    Infos("Moubarak", "Tchedre", "3ii", 6),
    Infos("Fatim", "Cisse", "3ii", 6),
    Infos("Adiba", "Toure", "3ii", 17),
  ];
  Map<String, dynamic> get stats => Calculsnotes.calculateStats(listeUtilisateurs);
  TextEditingController searchController = TextEditingController();
  String searchQuery = '';

  bool showList = true;
  TextEditingController nomController = TextEditingController();
  TextEditingController prenomController = TextEditingController();
  TextEditingController classeController = TextEditingController();
  TextEditingController notefinaleController = TextEditingController();
  
  @override
  void dispose() {
    nomController.dispose();
    prenomController.dispose();
    classeController.dispose();
    notefinaleController.dispose();
    searchController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gestion Utilisateur Liste'),
        actions: [
          InkWell(
            onTap: () {
              showList = !showList;
              setState(() {});
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Icon(Icons.add),
            ),
          ),
        ],
      ),
      body: showList ? showListView() : showForm(),
    );
  }
  Widget showListView() {
    final s = stats;
    final filtered = searchQuery.isEmpty
        ? listeUtilisateurs
        : listeUtilisateurs.where((u) => u.nom.toLowerCase().contains(searchQuery.toLowerCase())).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text("Moyenne: ${((s['average'] ?? 0.0) as double).toStringAsFixed(2)}", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("Min: ${s['min']}", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("Max: ${s['max']}", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("Admis: ${s['passedCount'] ?? listeUtilisateurs.where((u) => u.isPassed).length}", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("Non Admis: ${s['failedCount'] ?? listeUtilisateurs.where((u) => !u.isPassed).length}", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: TextField(
            controller: searchController,
            decoration: InputDecoration(
              labelText: 'Rechercher par nom',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (v) => setState(() => searchQuery = v),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final user = filtered[index];
              return InkWell(
                onTap: () {
                  final originalIndex = listeUtilisateurs.indexOf(user);
                  if (originalIndex != -1) _showEditDialog(user, originalIndex);
                },
                onDoubleTap: () {
                  setState(() {
                    listeUtilisateurs.remove(user);
                  });
                },
                child: ListTile(
                  title: Text("${user.nom} ${user.prenom}"),
                  subtitle: Text("Classe: ${user.classe} - Note Finale: ${user.notefinale}"),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _showEditDialog(Infos user, int index) async {
    final nomEdit = TextEditingController(text: user.nom);
    final prenomEdit = TextEditingController(text: user.prenom);
    final classeEdit = TextEditingController(text: user.classe);
    final noteEdit = TextEditingController(text: user.notefinale.toString());

    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Modifier utilisateur'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nomEdit, decoration: InputDecoration(labelText: 'Nom')),
              TextField(controller: prenomEdit, decoration: InputDecoration(labelText: 'Prénom')),
              TextField(controller: classeEdit, decoration: InputDecoration(labelText: 'Classe')),
              TextField(controller: noteEdit, decoration: InputDecoration(labelText: 'Note Finale'), keyboardType: TextInputType.number),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: Text('Annuler')),
          ElevatedButton(
            onPressed: () {
              final nom = nomEdit.text.trim();
              final prenom = prenomEdit.text.trim();
              final classe = classeEdit.text.trim();
              final noteStr = noteEdit.text.trim();
              final note = double.tryParse(noteStr) ?? user.notefinale;
              if (nom.isEmpty || prenom.isEmpty) return;
              setState(() {
                listeUtilisateurs[index] = Infos(nom, prenom, classe, note);
              });
              Navigator.of(context).pop();
            },
            child: Text('Enregistrer'),
          ),
        ],
      ),
    );
    nomEdit.dispose();
    prenomEdit.dispose();
    classeEdit.dispose();
    noteEdit.dispose();
  }

  Widget showForm() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(controller: nomController, decoration: InputDecoration(labelText: 'Nom')),
          TextField(controller: prenomController, decoration: InputDecoration(labelText: 'Prénom')),
          TextField(controller: classeController, decoration: InputDecoration(labelText: 'Classe')),
          TextField(controller: notefinaleController, decoration: InputDecoration(labelText: 'Note Finale'), keyboardType: TextInputType.number),
          SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              final nom = nomController.text.trim();
              final prenom = prenomController.text.trim();
              final classe = classeController.text.trim();
              final note = notefinaleController.text.trim();
              if (nom.isEmpty || prenom.isEmpty) return;
              setState(() {
                listeUtilisateurs.add(Infos(nom, prenom, classe, double.parse(note)));
                nomController.clear();
                prenomController.clear();
                classeController.clear();
                notefinaleController.clear();
                showList = true;
              });
            },
            child: Text('Ajouter'),
          ),
        ],
      ),
    );
  }
}

