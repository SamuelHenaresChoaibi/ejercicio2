import 'package:flutter/material.dart';
import '/providers/menu_provider.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Components', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), 
        backgroundColor: Colors.black,
        centerTitle: true),
      body: _crearLlista(),
    );
  }

  Widget _crearLlista() {
    return FutureBuilder(
      future: menuProvider.carregarDades(),
      builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
        print("FutureBuilder state: ${snapshot.connectionState}");

        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text("No hi ha dades"));
        }

        return ListView.builder(
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            final item = snapshot.data![index];
            return ListTile(
              title: Text(item['texte']),
              leading: Icon(_getIcon(item['icona'])),
              trailing: Icon(Icons.keyboard_arrow_right),
              onTap: () => print("Tocat: ${item['texte']}"),
            );
          },
        );
      },
    );
  }

  IconData _getIcon(String nom) {
    final map = {
      'add_alert': Icons.add_alert,
      'accessibility': Icons.accessibility,
      'folder_open': Icons.folder_open,
      'donut_large': Icons.donut_large,
      'input': Icons.input,
      'tune': Icons.tune,
      'list': Icons.list,
    };
    return map[nom] ?? Icons.help;
  }
}