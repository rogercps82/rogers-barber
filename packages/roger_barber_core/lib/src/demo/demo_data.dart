import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

  Map<String, Object?> toJson() => {
        'id': id,
        'name': name,
        'contactLabel': contactLabel,
        'isArchived': isArchived,
      };

  factory DemoClient.fromJson(Map<String, dynamic> json) => DemoClient(
        id: json['id'] as String,
        name: json['name'] as String,
        contactLabel: json['contactLabel'] as String,
        isArchived: json['isArchived'] as bool? ?? false,
      );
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
  DemoDataController._(this._preferences, this._clients);

  static const _storageKey = 'rogers_barber_demo_clients_v1';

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

  static Future<DemoDataController> load() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_storageKey);
    var clients = List<DemoClient>.of(_initialClients);

    if (saved != null) {
      try {
        final decoded = jsonDecode(saved) as List<dynamic>;
        clients = decoded
            .map((item) => DemoClient.fromJson(
                  Map<String, dynamic>.from(item as Map),
                ))
            .toList();
      } on FormatException {
        // Dados corrompidos: mantém o conjunto inicial seguro.
        clients = List<DemoClient>.of(_initialClients);
      } on TypeError {
        clients = List<DemoClient>.of(_initialClients);
      } catch (_) {
        clients = List<DemoClient>.of(_initialClients);
      }
    } else {
      await preferences.setString(
        _storageKey,
        jsonEncode(_initialClients.map((client) => client.toJson()).toList()),
      );
    }

    return DemoDataController._(preferences, clients);
  }

  final SharedPreferences _preferences;
  List<DemoClient> _clients;
  Future<void> _pendingWrite = Future<void>.value();

  List<DemoClient> get clients =>
      List.unmodifiable(_clients.where((client) => !client.isArchived));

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
    _changed();
  }

  void updateClient(String id, {required String name}) {
    final normalized = name.trim();
    if (normalized.isEmpty) return;
    _clients = _clients
        .map((client) =>
            client.id == id ? client.copyWith(name: normalized) : client)
        .toList();
    _changed();
  }

  void archiveClient(String id) {
    _clients = _clients
        .map((client) =>
            client.id == id ? client.copyWith(isArchived: true) : client)
        .toList();
    _changed();
  }

  Future<void> resetDemo() async {
    _clients = List<DemoClient>.of(_initialClients);
    _changed();
    await _pendingWrite;
  }

  void _changed() {
    notifyListeners();
    final snapshot =
        jsonEncode(_clients.map((client) => client.toJson()).toList());
    _pendingWrite = _pendingWrite.then(
      (_) async {
        await _preferences.setString(_storageKey, snapshot);
      },
      onError: (_) async {
        // Uma falha anterior não deve impedir as próximas tentativas de gravação.
        await _preferences.setString(_storageKey, snapshot);
      },
    );
  }
}
