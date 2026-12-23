import 'package:flutter/material.dart';
import 'package:roger_barber_core/roger_barber_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initialize();
  runApp(const RogerBarberClientsApp());
}

class RogerBarberClientsApp extends StatelessWidget {
  const RogerBarberClientsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Roger's Barber — Clientes",
      debugShowCheckedModeBanner: false,
      theme: BlackGoldTheme.dark,
      home: const ClientHomePage(),
    );
  }
}

class ClientHomePage extends StatelessWidget {
  const ClientHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ROGER'S BARBER"),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'DEMONSTRAÇÃO',
                style: TextStyle(
                  color: BlackGoldTheme.gold,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 24),
          Text(
            'Excelência em cada detalhe.',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: BlackGoldTheme.ivory,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Conheça os serviços e solicite seu horário. '
            'Nesta versão, os dados e as operações são demonstrativos.',
            style: TextStyle(color: BlackGoldTheme.secondaryText),
          ),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: () => _showDemoMessage(context),
            icon: const Icon(Icons.calendar_month_outlined),
            label: const Text('AGENDAR HORÁRIO'),
          ),
          const SizedBox(height: 28),
          Text('SERVIÇOS EM DESTAQUE',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: BlackGoldTheme.gold,
                    letterSpacing: 1.1,
                  )),
          const SizedBox(height: 12),
          for (final service in DemoDataController.services)
            Card(
              child: ListTile(
                title: Text(service.name),
                subtitle: Text('${service.durationMinutes} min · valor ilustrativo'),
                trailing: Text(
                  'R\$ ${service.illustrativePrice.toStringAsFixed(2).replaceAll('.', ',')}',
                  style: const TextStyle(
                    color: BlackGoldTheme.gold,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          const SizedBox(height: 20),
          const Text(
            'Protótipo comercial — não realiza reservas nem pagamentos reais.',
            style: TextStyle(color: BlackGoldTheme.secondaryText, fontSize: 12),
          ),
        ],
      ),
    );
  }

  void _showDemoMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Fluxo de agendamento demonstrativo em preparação.'),
      ),
    );
  }
}
