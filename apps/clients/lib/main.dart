import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:roger_barber_core/roger_barber_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initialize();
  runApp(const RogerBarberClientsApp());
}

class RogerBarberClientsApp extends StatelessWidget {
  const RogerBarberClientsApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: "Roger's Barber — Clientes", debugShowCheckedModeBanner: false,
    theme: Luxury.theme, home: const LuxuryIntro(child: ClientShell()));
}

class ClientShell extends StatefulWidget {
  const ClientShell({super.key});
  @override
  State<ClientShell> createState() => _ClientShellState();
}

class _ClientShellState extends State<ClientShell> {
  int selected = 0;
  void goBook() => setState(() => selected = 2);
  @override
  Widget build(BuildContext context) {
    final pages = [
      ClientHome(onBook: goBook, onServices: () => setState(() => selected = 1)),
      ServicesPage(onBook: goBook), const BookingPage(), const ClientProfilePage(),
    ];
    return Scaffold(
      appBar: AppBar(title: const BrandWordmark(), actions: [
        Padding(padding: const EdgeInsets.only(right: 16), child: Center(child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
          decoration: BoxDecoration(color: Luxury.gold.withValues(alpha: .12),
            borderRadius: BorderRadius.circular(20), border: Border.all(color: Luxury.line)),
          child: const Text('DEMO', style: TextStyle(color: Luxury.gold, fontSize: 9,
            fontWeight: FontWeight.w800, letterSpacing: 1.1)),
        ))),
      ]),
      body: AnimatedSwitcher(duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) => FadeTransition(opacity: animation,
          child: SlideTransition(position: Tween(begin: const Offset(0, .025), end: Offset.zero).animate(animation), child: child)),
        child: KeyedSubtree(key: ValueKey(selected), child: pages[selected])),
      bottomNavigationBar: NavigationBar(selectedIndex: selected,
        onDestinationSelected: (value) => setState(() => selected = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Início'),
          NavigationDestination(icon: Icon(Icons.content_cut_outlined), selectedIcon: Icon(Icons.content_cut), label: 'Serviços'),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), selectedIcon: Icon(Icons.calendar_month), label: 'Agendar'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Perfil'),
        ]),
    );
  }
}

class ClientHome extends StatelessWidget {
  const ClientHome({super.key, required this.onBook, required this.onServices});
  final VoidCallback onBook, onServices;
  @override
  Widget build(BuildContext context) => AnimatedPage(child: ListView(
    padding: const EdgeInsets.fromLTRB(18, 8, 18, 28), children: [
      const Text('BEM-VINDO À SUA MELHOR VERSÃO', style: TextStyle(color: Luxury.muted,
        fontSize: 9, letterSpacing: 1.7, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      Text('O ritual do homem\nque valoriza detalhes.', style: GoogleFonts.cinzel(
        fontSize: 26, height: 1.22, color: Luxury.ivory, fontWeight: FontWeight.w700)),
      const SizedBox(height: 18),
      LuxuryHero(title: 'Seu estilo.\nSua assinatura.',
        description: 'Precisão, cuidado e sofisticação em cada atendimento.',
        actionLabel: 'RESERVAR MEU HORÁRIO', onAction: onBook),
      const SizedBox(height: 24),
      const SectionHeading('Sua experiência'),
      const Row(children: [
        Expanded(child: _FeatureCard(icon: Icons.workspace_premium_outlined, title: 'Excelência', text: 'Cuidado em cada detalhe')),
        SizedBox(width: 10),
        Expanded(child: _FeatureCard(icon: Icons.auto_awesome, title: 'Seu estilo', text: 'Atendimento personalizado')),
      ]),
      const SizedBox(height: 24),
      SectionHeading('Serviços em destaque', action: 'VER TODOS', onAction: onServices),
      const SizedBox(height: 10),
      const ServiceCard(icon: Icons.content_cut, name: 'Corte premium', detail: 'Corte personalizado • 40 min', price: 'R\$ 45,00', imageUrl: 'https://images.unsplash.com/photo-1761931403671-d020a14928d9?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=75&w=480'),
      const SizedBox(height: 9),
      const ServiceCard(icon: Icons.face_retouching_natural, name: 'Barba & ritual', detail: 'Modelagem e toalha quente • 30 min', price: 'R\$ 30,00', imageUrl: 'https://images.unsplash.com/photo-1599011176306-4a96f1516d4d?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=75&w=480'),
      const SizedBox(height: 9),
      const ServiceCard(icon: Icons.auto_awesome, name: 'Experiência completa', detail: 'Corte + barba • 65 min', price: 'R\$ 68,00', imageUrl: 'https://images.unsplash.com/photo-1792523227995-9ac04cf1d94d?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=75&w=480'),
      const SizedBox(height: 24),
      Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Luxury.panel,
        borderRadius: BorderRadius.circular(16), border: Border.all(color: Luxury.line)),
        child: const Row(children: [
          Icon(Icons.info_outline, color: Luxury.gold, size: 20), SizedBox(width: 12),
          Expanded(child: Text('Ambiente de demonstração. Solicitações e valores são ilustrativos; ainda não há reserva real.',
            style: TextStyle(color: Luxury.muted, fontSize: 10, height: 1.5))),
        ])),
    ],
  ));
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.icon, required this.title, required this.text});
  final IconData icon; final String title, text;
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Luxury.panel, borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Luxury.line)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: Luxury.gold, size: 22), const SizedBox(height: 12),
      Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
      const SizedBox(height: 4), Text(text, style: const TextStyle(color: Luxury.muted, fontSize: 9)),
    ]));
}

class ServiceCard extends StatelessWidget {
  const ServiceCard({super.key, required this.icon, required this.name, required this.detail, required this.price, this.imageUrl});
  final IconData icon; final String name, detail, price; final String? imageUrl;
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(color: Luxury.panel, borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Luxury.line, width: .7)),
    child: Row(children: [
      Container(width: 46, height: 46, decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF4B391F), Color(0xFF211B12)]),
        borderRadius: BorderRadius.circular(13)), child: imageUrl == null ? Icon(icon, color: Luxury.goldBright, size: 23) : ClipRRect(borderRadius: BorderRadius.circular(13), child: Image.network(imageUrl!, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Icon(icon, color: Luxury.goldBright, size: 23)))),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4), Text(detail, style: const TextStyle(color: Luxury.muted, fontSize: 9)),
      ])),
      Text(price, style: GoogleFonts.manrope(color: Luxury.goldBright, fontWeight: FontWeight.w800, fontSize: 11)),
    ]));
}

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key, required this.onBook});
  final VoidCallback onBook;
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    Text('O menu de cuidados', style: GoogleFonts.cinzel(fontSize: 24, fontWeight: FontWeight.w700)),
    const SizedBox(height: 7),
    const Text('Escolha o ritual que combina com você.', style: TextStyle(color: Luxury.muted, fontSize: 11)),
    const SizedBox(height: 20),
    const ServiceCard(icon: Icons.content_cut, name: 'Corte premium', detail: 'Consultoria de estilo e acabamento • 40 min', price: 'R\$ 45,00', imageUrl: 'https://images.unsplash.com/photo-1761931403671-d020a14928d9?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=75&w=480'),
    const SizedBox(height: 10),
    const ServiceCard(icon: Icons.face_retouching_natural, name: 'Barba & ritual', detail: 'Desenho, toalha quente e finalização • 30 min', price: 'R\$ 30,00', imageUrl: 'https://images.unsplash.com/photo-1599011176306-4a96f1516d4d?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=75&w=480'),
    const SizedBox(height: 10),
    const ServiceCard(icon: Icons.auto_awesome, name: 'Experiência completa', detail: 'Corte + barba • 65 min', price: 'R\$ 68,00', imageUrl: 'https://images.unsplash.com/photo-1792523227995-9ac04cf1d94d?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=75&w=480'),
    const SizedBox(height: 10),
    const ServiceCard(icon: Icons.spa_outlined, name: 'Acabamento & cuidado', detail: 'Contorno e finalização • 20 min', price: 'R\$ 25,00', imageUrl: 'https://images.unsplash.com/photo-1599011176306-4a96f1516d4d?auto=format&fit=crop&fm=jpg&ixlib=rb-4.1.0&q=75&w=480'),
    const SizedBox(height: 22),
    FilledButton.icon(onPressed: onBook, icon: const Icon(Icons.calendar_month), label: const Text('ESCOLHER HORÁRIO')),
    const SizedBox(height: 12),
    const Text('Preços demonstrativos, sujeitos à configuração do estabelecimento.',
      textAlign: TextAlign.center, style: TextStyle(color: Luxury.muted, fontSize: 9)),
  ]);
}

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});
  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  String service = 'Corte premium', barber = 'Qualquer profissional', time = '10:00';
  DateTime date = DateTime.now().add(const Duration(days: 1));
  bool sent = false;
  final times = const ['09:00', '09:30', '10:00', '10:30', '11:00', '13:30', '14:00', '15:00', '16:00'];
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    Text('Agende seu momento', style: GoogleFonts.cinzel(fontSize: 24, fontWeight: FontWeight.w700)),
    const SizedBox(height: 6),
    const Text('Monte sua solicitação em poucos passos.', style: TextStyle(color: Luxury.muted, fontSize: 11)),
    const SizedBox(height: 22),
    const SectionHeading('01 · Escolha o serviço'),
    DropdownButtonFormField<String>(value: service, dropdownColor: Luxury.panel2,
      decoration: const InputDecoration(prefixIcon: Icon(Icons.content_cut, color: Luxury.gold)),
      items: const ['Corte premium', 'Barba & ritual', 'Experiência completa', 'Acabamento & cuidado']
        .map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
      onChanged: (v) => setState(() { service = v ?? service; sent = false; })),
    const SizedBox(height: 20),
    const SectionHeading('02 · Profissional'),
    DropdownButtonFormField<String>(value: barber, dropdownColor: Luxury.panel2,
      decoration: const InputDecoration(prefixIcon: Icon(Icons.person_outline, color: Luxury.gold)),
      items: const ['Qualquer profissional', 'Arthur · Especialista em fade', 'Miguel · Corte clássico', 'Rafael · Barba & visagismo']
        .map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
      onChanged: (v) => setState(() { barber = v ?? barber; sent = false; })),
    const SizedBox(height: 20),
    const SectionHeading('03 · Data'),
    OutlinedButton.icon(onPressed: () async {
      final picked = await showDatePicker(context: context, initialDate: date,
        firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 90)),
        builder: (context, child) => Theme(data: Luxury.theme.copyWith(colorScheme:
          const ColorScheme.dark(primary: Luxury.gold, surface: Luxury.panel,
            onPrimary: Luxury.black, onSurface: Luxury.ivory)), child: child!));
      if (picked != null) setState(() { date = picked; sent = false; });
    }, icon: const Icon(Icons.calendar_month),
      label: Text(date.day.toString().padLeft(2,'0') + '/' + date.month.toString().padLeft(2,'0') + '/' + date.year.toString())),
    const SizedBox(height: 20),
    const SectionHeading('04 · Horário disponível'),
    Wrap(spacing: 8, runSpacing: 8, children: times.map((v) => ChoiceChip(
      label: Text(v), selected: time == v,
      onSelected: (_) => setState(() { time = v; sent = false; }),
      selectedColor: Luxury.gold, backgroundColor: Luxury.panel,
      labelStyle: TextStyle(color: time == v ? Luxury.black : Luxury.ivory,
        fontWeight: FontWeight.w700, fontSize: 11),
      side: const BorderSide(color: Luxury.line),
    )).toList()),
    const SizedBox(height: 24),
    FilledButton.icon(onPressed: () => setState(() => sent = true),
      icon: const Icon(Icons.send_rounded), label: const Text('ENVIAR SOLICITAÇÃO DEMO')),
    if (sent) ...[
      const SizedBox(height: 14),
      Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(
        color: const Color(0xFF183025), borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF47795C))),
        child: const Text('Solicitação simulada criada nesta tela. Nenhum horário foi reservado e nada foi enviado ao servidor.',
          style: TextStyle(color: Color(0xFFD6F0DF), fontSize: 11, height: 1.5))),
    ],
    const SizedBox(height: 14),
    const Text('Na versão demonstrativa, os horários são exemplos e não representam disponibilidade em tempo real.',
      style: TextStyle(color: Luxury.muted, fontSize: 9, height: 1.5)),
  ]);
}

class ClientProfilePage extends StatelessWidget {
  const ClientProfilePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const SizedBox(height: 10), const Center(child: BrandMark(size: 76)),
    const SizedBox(height: 16),
    Center(child: Text('Sua área exclusiva', style: GoogleFonts.cinzel(fontSize: 23, fontWeight: FontWeight.w700))),
    const SizedBox(height: 7),
    const Center(child: Text('Entre para acompanhar sua experiência.', style: TextStyle(color: Luxury.muted, fontSize: 10))),
    const SizedBox(height: 24),
    const LuxuryTile(icon: Icons.person_outline, title: 'Meus dados', subtitle: 'Perfil demonstrativo'),
    const SizedBox(height: 9),
    const LuxuryTile(icon: Icons.history, title: 'Histórico', subtitle: 'Seus atendimentos aparecerão aqui'),
    const SizedBox(height: 9),
    const LuxuryTile(icon: Icons.stars_outlined, title: "Clube Roger's", subtitle: 'Fidelidade demonstrativa'),
    const SizedBox(height: 9),
    const LuxuryTile(icon: Icons.card_giftcard_outlined, title: 'Indique e ganhe', subtitle: 'Programa em preparação'),
    const SizedBox(height: 22),
    const Text('Cadastro, autenticação e sincronização ainda não estão conectados nesta versão.',
      textAlign: TextAlign.center, style: TextStyle(color: Luxury.muted, fontSize: 9, height: 1.5)),
  ]);
}
