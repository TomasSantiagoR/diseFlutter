import 'package:flutter/material.dart';
import '../models/client.dart';

class ClientDetailScreen extends StatelessWidget {
  final Client client;
  const ClientDetailScreen({super.key, required this.client});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge;
    return Scaffold(
      appBar: AppBar(title: Text(client.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(client.faculty, style: titleStyle?.copyWith(color: Colors.grey[600])),
          const SizedBox(height: 16),
          const Divider(),
          _infoRow('Responsable:', client.responsible),
          _infoRow('Solicitudes Activas:', '${client.activeRequests}'),
          const SizedBox(height: 24),
          Text('Presupuesto', style: titleStyle),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: client.budgetPercentSpent,
            minHeight: 12,
            backgroundColor: Colors.grey[300],
            valueColor: AlwaysStoppedAnimation<Color>(
              client.budgetPercentSpent > 0.8 ? Colors.red : Colors.green),
          ),
          const SizedBox(height: 8),
          Text('Gastado: \$${client.budgetSpent.toStringAsFixed(2)} '
               'de \$${client.budgetAllocated.toStringAsFixed(2)}'),
        ]),
      ),
    );
  }

  Widget _infoRow(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      Flexible(child: Text(value, textAlign: TextAlign.right)),
    ]),
  );
}
