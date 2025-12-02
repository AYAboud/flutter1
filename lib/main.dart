import 'package:flutter/material.dart';
import 'produit_box.dart';
import 'add_produit.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ProduitsList(),
    );
  }
}

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  // Liste : [nomProduit, sélectionné]
  List<List<dynamic>> liste = [
    ["Produit 1", false],
    ["Produit 2", false],
    ["Produit 3", false],
  ];

  // Contrôleur pour ajouter un produit
  final TextEditingController nomController = TextEditingController();

  void onChanged(bool? value, int index) {
    setState(() {
      liste[index][1] = value!;
    });
  }

  void addProduit() {
    showDialog(
      context: context,
      builder: (context) {
        return AddProduit(
          nomController: nomController,
          onAdd: () {
            setState(() {
              liste.add([nomController.text, false]);
              nomController.clear();
            });
            Navigator.pop(context);
          },
          onCancel: () {
            Navigator.pop(context);
          },
        );
      },
    );
  }

  void delProduit(int index) {
    setState(() {
      liste.removeAt(index);
    });
  }

  void delProduitsSelectionnes() {
    setState(() {
      liste.removeWhere((produit) => produit[1] == true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Produits"),
        actions: [
          IconButton(
            onPressed: delProduitsSelectionnes,
            icon: const Icon(Icons.delete_sweep),
            tooltip: "Supprimer les produits sélectionnés",
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addProduit,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: liste.length,
        itemBuilder: (context, index) {
          return ProduitBox(
            nomProduit: liste[index][0],
            selProduit: liste[index][1],
            onChanged: (value) => onChanged(value, index),
            delProduit: (context) => delProduit(index),
          );
        },
      ),
    );
  }
}
