import 'package:flutter/material.dart';
import '../models/client.dart';

class ClientListItem extends StatelessWidget {
  final Client client;
  final VoidCallback onTap;

  const ClientListItem({super.key, required this.client, required this.onTap});

  Widget _budgetDot(double p) {
  Color c = Colors.green;
  if (p > 0.8) c = Colors.red;
  else if (p > 0.5) c = Colors.orange;

  return Container(
    width: 12,
    height: 12,
    decoration: BoxDecoration(
      color: c,
      shape: BoxShape.circle,
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(child: Text(client.name[0])),
        title: Text(client.name),
        subtitle: Text(client.faculty),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          Text('${client.activeRequests} activas'),
          const SizedBox(width: 8),
          _budgetDot(client.budgetPercentSpent),
        ]),
        onTap: onTap,
      ),
    );
  }
}
