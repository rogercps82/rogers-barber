import 'package:flutter/material.dart';
import 'package:roger_barber_core/roger_barber_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initialize();
  final data = await DemoDataController.load();
  runApp(RogerBarberAdminApp(data: data));
}

class RogerBarberAdminApp extends StatelessWidget {
  const RogerBarberAdminApp({required this.data, super.key});

  final DemoDataController data;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Roger's Barber — ADM",
      debugShowCheckedModeBanner: false,
      theme: BlackGoldTheme.dark,
      home: DemoManagerPage(data: data),
    );
  }
}

class DemoManagerPage extends StatefulWidget {
  const DemoManagerPage({required this.data, super.key});

  final DemoDataController data;

  @override
  State<DemoManagerPage> createState() => _DemoManagerPageState();
}

class _DemoManagerPageState extends State<DemoManagerPage> {
  DemoDataController get data => widget.data;

  @override
  void initState() {
    super.initState();
    data.addListener(_refresh);
  }

  @override
  void dispose() {
    data.removeListener(_refresh);
    data.dispose();
    super.dispose();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ROGER'S BARBER — ADM"),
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
                  letterSpacing: 1.1,
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addClient,
        backgroundColor: BlackGoldTheme.gold,
        foregroundColor: BlackGoldTheme.black,
        icon: const Icon(Icons.person_add_alt_1),
        label: const Text('NOVO CLIENTE'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Gerenciar amostras',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: BlackGoldTheme.ivory,
                    fontWeight: FontWeight.w600,
                  )),
          const SizedBox(height: 6),
          const Text(
            'Cadastros fictícios salvos neste dispositivo. '
            'Nenhuma mensagem ou cobrança real é enviada.',
            style: TextStyle(color: BlackGoldTheme.secondaryText),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _metric('CLIENTES', '${data.clients.length}')),
              const SizedBox(width: 10),
              Expanded(child: _metric(
                'SERVIÇOS',
                '${DemoDataController.services.length}',
              )),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text('CLIENTES DE DEMONSTRAÇÃO',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: BlackGoldTheme.gold,
                          letterSpacing: 0.8,
                        )),
              ),
              TextButton(
                onPressed: _confirmReset,
                child: const Text('RESTAURAR EXEMPLOS'),
              ),
            ],
          ),
          for (final client in data.clients)
            Card(
              child: ListTile(
                title: Text(client.name),
                subtitle: Text(client.contactLabel),
                trailing: PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'edit') _editClient(client);
                    if (value == 'archive') data.archiveClient(client.id);
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'edit', child: Text('Editar')),
                    PopupMenuItem(value: 'archive', child: Text('Arquivar')),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text('CATÁLOGO ILUSTRATIVO',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: BlackGoldTheme.gold,
                    letterSpacing: 0.8,
                  )),
          for (final service in DemoDataController.services)
            Card(
              child: ListTile(
                title: Text(service.name),
                subtitle: Text('${service.durationMinutes} minutos'),
                trailing: Text(
                  'R\$ ${service.illustrativePrice.toStringAsFixed(2).replaceAll('.', ',')}',
                  style: const TextStyle(color: BlackGoldTheme.gold),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _metric(String label, String value) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(
                color: BlackGoldTheme.secondaryText,
                fontSize: 11,
              )),
              const SizedBox(height: 8),
              Text(value, style: const TextStyle(
                color: BlackGoldTheme.gold,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              )),
            ],
          ),
        ),
      );

  Future<void> _addClient() async {
    final name = await _clientNameDialog('Novo cliente de demonstração');
    if (name != null) data.addClient(name: name);
  }

  Future<void> _editClient(DemoClient client) async {
    final name = await _clientNameDialog(
      'Editar cliente',
      initial: client.name,
    );
    if (name != null) data.updateClient(client.id, name: name);
  }

  Future<String?> _clientNameDialog(String title, {String initial = ''}) async {
    final controller = TextEditingController(text: initial);
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Nome fictício'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, controller.text),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
    controller.dispose();
    return result;
  }

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Restaurar exemplos?'),
        content: const Text(
          'As alterações feitas nos cadastros desta demonstração serão perdidas.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Restaurar'),
          ),
        ],
      ),
    );
    if (confirmed == true) await data.resetDemo();
  }
}
