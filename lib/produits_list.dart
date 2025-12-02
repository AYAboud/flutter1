import 'package:flutter/material.dart';
import 'produit_box.dart';

class ProduitsList extends StatelessWidget {
  const ProduitsList({super.key});

  @override
  Widget build(BuildContext context) {
    // ✅ Étape 9 : Déclaration de la liste
    List liste = [
      ["1 Produit", false],
      ["2 Produit", true],
      ["3 Produit", false],
      ["4 Produit", false],
      ["5 Produit", false],
    ];

    // ✅ Étape 10–11 : Scaffold + AppBar + ListView.builder
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes produits"),
      ),
      body: ListView.builder(
        itemCount: liste.length,
        itemBuilder: (context, index) {
          return ProduitBox(
            nomProduit: liste[index][0],
          );
        },
      ),
    );
  }
}
