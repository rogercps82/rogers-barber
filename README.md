# Roger's Barber

Protótipo comercial com dois aplicativos Flutter independentes:

- `apps/clients`: Roger's Barber — Clientes.
- `apps/admin`: Roger's Barber — ADM.
- `packages/roger_barber_core`: tema e modelos compartilhados.

## Estado atual

A fundação contém os dois pontos de entrada Flutter, tema Black Gold Luxury, catálogo ilustrativo e editor local de amostras de clientes no ADM. Os registros de clientes de demonstração são salvos localmente no dispositivo do ADM usando SharedPreferences e restaurados ao reabrir o app.

Esta persistência é local ao aplicativo/dispositivo: ainda não sincroniza automaticamente com o app Clientes nem entre aparelhos. Os dados podem ser apagados se o armazenamento do app for limpo ou se o aplicativo for desinstalado. A integração Supabase está preparada como fundação, mas ainda depende da criação de um projeto Free, configuração das credenciais e aplicação da migração SQL. A sincronização efetiva, autenticação e agenda completa ainda não estão implementadas. Não é um APK pronto para instalação.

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

## Backend gratuito (preparação)

A arquitetura usa Supabase Free + PostgreSQL como servidor compartilhado. Os dois apps continuam abrindo sem credenciais, em modo local. Configure `SUPABASE_URL` e `SUPABASE_PUBLISHABLE_KEY` por `--dart-define` somente após criar o projeto; nunca coloque `service_role` ou segredos no aplicativo ou no repositório. A migração inicial está em `supabase/migrations/001_initial_demo_schema.sql`.

O plano Free pode pausar projetos com baixa atividade e não oferece backups automáticos; mantenha dados demonstrativos e exportações locais. Não use dados reais até concluir autenticação, RLS e testes de segurança.

## Documentação

- [Fundação do produto](docs/FOUNDATION_BLACK_GOLD_LUXURY.md)
- [Dados de demonstração e editor ADM](docs/DEMO_DATA_AND_ADMIN_EDITOR.md)
