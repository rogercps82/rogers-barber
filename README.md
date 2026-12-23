# Roger's Barber

Protótipo comercial com dois aplicativos Flutter independentes:

- `apps/clients`: Roger's Barber — Clientes.
- `apps/admin`: Roger's Barber — ADM.
- `packages/roger_barber_core`: tema e modelos compartilhados.

## Estado atual

A fundação contém os dois pontos de entrada Flutter, tema Black Gold Luxury, catálogo ilustrativo e editor local de amostras de clientes no ADM. Os registros de clientes de demonstração são salvos localmente no dispositivo do ADM usando SharedPreferences e restaurados ao reabrir o app.

Esta persistência é local ao aplicativo/dispositivo: ainda não sincroniza automaticamente com o app Clientes nem entre aparelhos. Os dados podem ser apagados se o armazenamento do app for limpo ou se o aplicativo for desinstalado. Autenticação, backend, agenda completa, sincronização e distribuição ainda não foram implementados. Não é um APK pronto para instalação.

Todos os dados e operações são fictícios. Não há processamento real de pagamentos nem envio de mensagens ou notificações.

## Executar

Requer Flutter SDK instalado.

Clientes:
```bash
cd apps/clients
flutter pub get
flutter run
```

ADM:
```bash
cd apps/admin
flutter pub get
flutter run
```

## Documentação

- [Fundação do produto](docs/FOUNDATION_BLACK_GOLD_LUXURY.md)
- [Dados de demonstração e editor ADM](docs/DEMO_DATA_AND_ADMIN_EDITOR.md)
