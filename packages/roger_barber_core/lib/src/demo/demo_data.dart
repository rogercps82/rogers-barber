import 'package:flutter/foundation.dart';

@immutable
class DemoClient {
  const DemoClient({
    required this.id,
    required this.name,
    required this.contactLabel,
    this.isArchived = false,
  });

  final String id;
  final String name;
  final String contactLabel;
  final bool isArchived;

  DemoClient copyWith({String? name, String? contactLabel, bool? isArchived}) {
    return DemoClient(
      id: id,
      name: name ?? this.name,
      contactLabel: contactLabel ?? this.contactLabel,
      isArchived: isArchived ?? this.isArchived,
    );
  }
}

@immutable
class DemoService {
  const DemoService({
    required this.id,
    required this.name,
    required this.durationMinutes,
    required this.illustrativePrice,
  });

  final String id;
  final String name;
  final int durationMinutes;
  final double illustrativePrice;
}

class DemoDataController extends ChangeNotifier {
  DemoDataController() : _clients = List<DemoClient>.of(_initialClients);

  static const _initialClients = <DemoClient>[
    DemoClient(
      id: 'sample-client-001',
      name: 'Cliente Demonstração 01',
      contactLabel: 'Contato fictício — não funcional',
    ),
    DemoClient(
      id: 'sample-client-002',
      name: 'Cliente Demonstração 02',
      contactLabel: 'Contato fictício — não funcional',
    ),
  ];

  static const services = <DemoService>[
    DemoService(
      id: 'sample-service-001',
      name: 'Corte clássico',
      durationMinutes: 40,
      illustrativePrice: 45,
    ),
    DemoService(
      id: 'sample-service-002',
      name: 'Barba',
      durationMinutes: 30,
      illustrativePrice: 30,
    ),
    DemoService(
      id: 'sample-service-003',
      name: 'Corte + barba',
      durationMinutes: 65,
      illustrativePrice: 68,
    ),
  ];

  List<DemoClient> get clients =>
      List.unmodifiable(_clients.where((client) => !client.isArchived));

  List<DemoClient> _clients;

  void addClient({required String name}) {
    final normalized = name.trim();
    if (normalized.isEmpty) return;
    _clients = [
      ..._clients,
      DemoClient(
        id: 'local-${DateTime.now().microsecondsSinceEpoch}',
        name: normalized,
        contactLabel: 'Contato fictício — não funcional',
      ),
    ];
    notifyListeners();
  }

  void updateClient(String id, {required String name}) {
    final normalized = name.trim();
    if (normalized.isEmpty) return;
    _clients = _clients
        .map((client) => client.id == id ? client.copyWith(name: normalized) : client)
        .toList();
    notifyListeners();
  }

  void archiveClient(String id) {
    _clients = _clients
        .map((client) => client.id == id ? client.copyWith(isArchived: true) : client)
        .toList();
    notifyListeners();
  }

  void resetDemo() {
    _clients = List<DemoClient>.of(_initialClients);
    notifyListeners();
  }
}
