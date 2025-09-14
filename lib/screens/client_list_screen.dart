import 'package:flutter/material.dart';
import '../models/client.dart';
import '../widgets/client_list_item.dart';
import 'client_detail_screen.dart';

final List<Client> dummyClients = [
  Client(
    id: '1',
    name: 'Facultad de Ingeniería',
    faculty: 'Ingeniería y Ciencias Básicas',
    responsible: 'Dra. Ana Pérez',
    budgetAllocated: 50000, budgetSpent: 20000, activeRequests: 5),
  Client(
    id: '2',
    name: 'Laboratorio de Biotecnología',
    faculty: 'Ciencias de la Salud',
    responsible: 'Dr. Juan Rodríguez',
    budgetAllocated: 75000, budgetSpent: 70000, activeRequests: 2),
  Client(
    id: '3',
    name: 'Departamento de Diseño Gráfico',
    faculty: 'Artes y Diseño',
    responsible: 'Prof. Sofia Vergara',
    budgetAllocated: 30000, budgetSpent: 15000, activeRequests: 8),
];

class ClientListScreen extends StatelessWidget {
  const ClientListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unidades Solicitantes')),
      body: ListView.builder(
        itemCount: dummyClients.length,
        itemBuilder: (_, i) {
          final c = dummyClients[i];
          return ClientListItem(
            client: c,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ClientDetailScreen(client: c)),
            ),
          );
        },
      ),
    );
  }
}
