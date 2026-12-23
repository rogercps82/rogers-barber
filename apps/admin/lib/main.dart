import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
  Widget build(BuildContext context) => MaterialApp(
    title: "Roger's Barber — ADM", debugShowCheckedModeBanner: false,
    theme: Luxury.theme, home: LuxuryIntro(child: AdminShell(data: data)));
}

class AdminShell extends StatefulWidget {
  const AdminShell({required this.data, super.key});
  final DemoDataController data;
  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int selected = 0;
  DemoDataController get data => widget.data;
  @override
  void initState() { super.initState(); data.addListener(refresh); }
  @override
  void dispose() { data.removeListener(refresh); data.dispose(); super.dispose(); }
  void refresh() { if (mounted) setState(() {}); }

  @override
  Widget build(BuildContext context) {
    final pages = [
      AdminDashboard(data: data, onOpen: (v) => setState(() => selected = v)),
      ClientsManager(data: data),
      const AgendaDemoPage(),
      const AdminToolsPage(),
    ];
    return Scaffold(
      appBar: AppBar(title: const BrandWordmark(subtitle: 'PAINEL DE GESTÃO'),
        actions: [Padding(padding: const EdgeInsets.only(right: 14),
          child: Center(child: Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(color: Luxury.gold.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(20), border: Border.all(color: Luxury.line)),
            child: const Text('ADM • DEMO', style: TextStyle(color: Luxury.gold,
              fontSize: 8, fontWeight: FontWeight.w800, letterSpacing: .8))))]),
      body: AnimatedSwitcher(duration: const Duration(milliseconds: 280),
        child: KeyedSubtree(key: ValueKey(selected), child: pages[selected])),
      bottomNavigationBar: NavigationBar(selectedIndex: selected,
        onDestinationSelected: (v) => setState(() => selected = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Painel'),
          NavigationDestination(icon: Icon(Icons.people_outline), selectedIcon: Icon(Icons.people), label: 'Clientes'),
          NavigationDestination(icon: Icon(Icons.event_note_outlined), selectedIcon: Icon(Icons.event_note), label: 'Agenda'),
          NavigationDestination(icon: Icon(Icons.tune_rounded), selectedIcon: Icon(Icons.tune), label: 'Gestão'),
        ]),
    );
  }
}

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key, required this.data, required this.onOpen});
  final DemoDataController data;
  final ValueChanged<int> onOpen;
  @override
  Widget build(BuildContext context) => AnimatedPage(child: ListView(padding: const EdgeInsets.all(18), children: [
    const Text('CENTRAL DE COMANDO', style: TextStyle(color: Luxury.muted,
      fontSize: 9, letterSpacing: 1.8, fontWeight: FontWeight.w800)),
    const SizedBox(height: 8),
    Text('Gestão com\nelegância e precisão.', style: GoogleFonts.cinzel(
      fontSize: 25, height: 1.2, fontWeight: FontWeight.w700)),
    const SizedBox(height: 18),
    const LuxuryHero(title: 'O padrão Roger\'s Barber.',
      description: 'Sua operação, sua equipe e a experiência de cada cliente em um só lugar.',
      actionLabel: 'ABRIR A AGENDA', onAction: _noop),
    const SizedBox(height: 20),
    const SectionHeading('Visão geral'),
    Row(children: [
      Expanded(child: GoldMetric(label: 'Clientes ativos', value: data.clients.length.toString(), icon: Icons.people_alt_outlined)),
      const SizedBox(width: 9),
      const Expanded(child: GoldMetric(label: 'Serviços', value: '03', icon: Icons.content_cut)),
    ]),
    const SizedBox(height: 9),
    const Row(children: [
      Expanded(child: GoldMetric(label: 'Pedidos hoje', value: '04', icon: Icons.calendar_today_outlined)),
      SizedBox(width: 9),
      Expanded(child: GoldMetric(label: 'Em espera', value: '02', icon: Icons.hourglass_top_rounded)),
    ]),
    const SizedBox(height: 22),
    const SectionHeading('Acesso rápido'),
    LuxuryTile(icon: Icons.people_alt_outlined, title: 'Clientes de demonstração',
      subtitle: 'Adicionar, editar e arquivar cadastros fictícios',
      onTap: () => onOpen(1)),
    const SizedBox(height: 9),
    LuxuryTile(icon: Icons.event_available_outlined, title: 'Agenda demonstrativa',
      subtitle: 'Simular aprovação e recusa de pedidos',
      onTap: () => onOpen(2)),
    const SizedBox(height: 9),
    LuxuryTile(icon: Icons.inventory_2_outlined, title: 'Gestão e catálogo',
      subtitle: 'Visualizar módulos planejados',
      onTap: () => onOpen(3)),
    const SizedBox(height: 18),
    const DemoNotice(),
  ]));
  static void _noop() {}
}

class ClientsManager extends StatelessWidget {
  const ClientsManager({super.key, required this.data});
  final DemoDataController data;
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    Text('Clientes', style: GoogleFonts.cinzel(fontSize: 25, fontWeight: FontWeight.w700)),
    const SizedBox(height: 6),
    const Text('Cadastros fictícios armazenados neste aparelho.', style: TextStyle(color: Luxury.muted, fontSize: 10)),
    const SizedBox(height: 18),
    Row(children: [
      Expanded(child: GoldMetric(label: 'Ativos', value: data.clients.length.toString(), icon: Icons.person_outline)),
      const SizedBox(width: 10),
      Expanded(child: GoldMetric(label: 'Serviços', value: DemoDataController.services.length.toString(), icon: Icons.content_cut)),
    ]),
    const SizedBox(height: 18),
    Row(children: [
      const Expanded(child: SectionHeading('Base de demonstração')),
      TextButton.icon(onPressed: () => _edit(context, data), icon: const Icon(Icons.add, size: 17),
        label: const Text('NOVO')),
    ]),
    for (final client in data.clients) ...[
      LuxuryTile(icon: Icons.account_circle_outlined, title: client.name,
        subtitle: client.contactLabel,
        trailing: PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert, color: Luxury.gold),
          onSelected: (v) {
            if (v == 'edit') _edit(context, data, client);
            if (v == 'archive') data.archiveClient(client.id);
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'edit', child: Text('Editar')),
            PopupMenuItem(value: 'archive', child: Text('Arquivar')),
          ])),
      const SizedBox(height: 8),
    ],
    const SizedBox(height: 12),
    OutlinedButton.icon(onPressed: () async {
      final yes = await showDialog<bool>(context: context, builder: (ctx) => AlertDialog(
        title: const Text('Restaurar exemplos?'),
        content: const Text('Os cadastros fictícios serão restaurados ao conjunto inicial.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Restaurar')),
        ]));
      if (yes == true) await data.resetDemo();
    }, icon: const Icon(Icons.restart_alt), label: const Text('RESTAURAR AMOSTRAS')),
    const SizedBox(height: 14), const DemoNotice(),
  ]);

  static Future<void> _edit(BuildContext context, DemoDataController data, [DemoClient? client]) async {
    final controller = TextEditingController(text: client?.name ?? '');
    final name = await showDialog<String>(context: context, builder: (ctx) => AlertDialog(
      title: Text(client == null ? 'Novo cliente fictício' : 'Editar cliente'),
      content: TextField(controller: controller, autofocus: true,
        decoration: const InputDecoration(labelText: 'Nome demonstrativo')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
        FilledButton(onPressed: () => Navigator.pop(ctx, controller.text.trim()), child: const Text('Salvar')),
      ]));
    controller.dispose();
    if (name == null || name.trim().isEmpty) return;
    if (client == null) data.addClient(name: name);
    else data.updateClient(client.id, name: name);
  }
}

class AgendaDemoPage extends StatefulWidget {
  const AgendaDemoPage({super.key});
  @override
  State<AgendaDemoPage> createState() => _AgendaDemoPageState();
}

class _AgendaDemoPageState extends State<AgendaDemoPage> {
  final statuses = ['Pendente', 'Pendente', 'Confirmado', 'Concluído'];
  final names = ['Cliente Demonstração 01', 'Cliente Demonstração 02',
    'Cliente Demonstração 03', 'Cliente Demonstração 04'];
  final services = ['Corte premium', 'Barba & ritual', 'Experiência completa', 'Corte premium'];
  final hours = ['09:30', '10:30', '13:00', '15:00'];
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    Text('Agenda', style: GoogleFonts.cinzel(fontSize: 25, fontWeight: FontWeight.w700)),
    const SizedBox(height: 6),
    const Text('Pedidos e atendimentos fictícios para apresentação.', style: TextStyle(color: Luxury.muted, fontSize: 10)),
    const SizedBox(height: 18),
    const SectionHeading('Hoje · demonstração'),
    for (var i = 0; i < names.length; i++) ...[
      Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(
        color: Luxury.panel, borderRadius: BorderRadius.circular(16), border: Border.all(color: Luxury.line)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(hours[i], style: GoogleFonts.cinzel(color: Luxury.goldBright, fontSize: 19, fontWeight: FontWeight.w700)),
            const Spacer(),
            _StatusPill(status: statuses[i]),
          ]),
          const SizedBox(height: 10),
          Text(names[i], style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
          const SizedBox(height: 3),
          Text(services[i] + ' · Profissional demonstrativo', style: const TextStyle(color: Luxury.muted, fontSize: 10)),
          if (statuses[i] == 'Pendente') ...[
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: OutlinedButton(onPressed: () => setState(() => statuses[i] = 'Recusado'),
                child: const Text('RECUSAR', style: TextStyle(fontSize: 9)))),
              const SizedBox(width: 8),
              Expanded(child: FilledButton(onPressed: () => setState(() => statuses[i] = 'Confirmado'),
                child: const Text('APROVAR', style: TextStyle(fontSize: 9)))),
            ]),
          ],
        ]),
      ),
      const SizedBox(height: 10),
    ],
    const DemoNotice(),
  ]);
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});
  final String status;
  @override
  Widget build(BuildContext context) {
    final color = status == 'Confirmado' || status == 'Concluído'
      ? const Color(0xFF80C79A) : status == 'Recusado'
      ? const Color(0xFFE77970) : Luxury.gold;
    return Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(color: color.withValues(alpha: .12), borderRadius: BorderRadius.circular(20)),
      child: Text(status.toUpperCase(), style: TextStyle(color: color, fontSize: 8, fontWeight: FontWeight.w800)));
  }
}

class AdminToolsPage extends StatelessWidget {
  const AdminToolsPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    Text('Gestão', style: GoogleFonts.cinzel(fontSize: 25, fontWeight: FontWeight.w700)),
    const SizedBox(height: 6),
    const Text('Módulos previstos para a versão completa.', style: TextStyle(color: Luxury.muted, fontSize: 10)),
    const SizedBox(height: 20),
    const LuxuryTile(icon: Icons.content_cut, title: 'Serviços e preços', subtitle: 'Catálogo ilustrativo; editor completo em construção'),
    const SizedBox(height: 9),
    const LuxuryTile(icon: Icons.badge_outlined, title: 'Equipe e especialidades', subtitle: 'Contas e permissões ainda não conectadas'),
    const SizedBox(height: 9),
    const LuxuryTile(icon: Icons.inventory_2_outlined, title: 'Estoque', subtitle: 'Controle de produtos e movimentações em construção'),
    const SizedBox(height: 9),
    const LuxuryTile(icon: Icons.loyalty_outlined, title: 'Fidelidade e promoções', subtitle: 'Regras configuráveis ainda não implementadas'),
    const SizedBox(height: 9),
    const LuxuryTile(icon: Icons.bar_chart_rounded, title: 'Relatórios financeiros', subtitle: 'Valores e gráficos reais ainda não conectados'),
    const SizedBox(height: 9),
    const LuxuryTile(icon: Icons.backup_outlined, title: 'Backup e auditoria', subtitle: 'Não há rotina automática nesta demonstração'),
    const SizedBox(height: 20),
    const DemoNotice(),
  ]);
}

class DemoNotice extends StatelessWidget {
  const DemoNotice({super.key});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Luxury.panel2, borderRadius: BorderRadius.circular(14),
      border: Border.all(color: Luxury.line)),
    child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(Icons.info_outline, color: Luxury.gold, size: 18), SizedBox(width: 10),
      Expanded(child: Text('MODO DEMONSTRAÇÃO: dados fictícios e alterações locais. Não há autenticação, sincronização, pagamentos ou notificações reais.',
        style: TextStyle(color: Luxury.muted, fontSize: 9, height: 1.55))),
    ]));
}
