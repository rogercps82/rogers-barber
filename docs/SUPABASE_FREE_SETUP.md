# Supabase Free — preparação do protótipo

## Estado

Esta etapa adiciona a dependência Flutter do Supabase, uma inicialização opcional por configuração de build e a primeira migração SQL com políticas RLS. **Ainda não existe projeto Supabase conectado e a sincronização entre apps ainda não está ativa.**

Sem credenciais, os aplicativos devem continuar iniciando em modo local. O armazenamento SharedPreferences atual continua sendo apenas local ao aplicativo/dispositivo.

## Criar o projeto

1. Acesse o [painel Supabase](https://supabase.com/dashboard).
2. Crie uma organização/projeto usando exclusivamente o plano **Free**.
3. Não selecione Pro, não adicione cartão e não habilite complementos pagos.
4. Abra o SQL Editor e aplique o arquivo `supabase/migrations/001_initial_demo_schema.sql`.
5. Copie a Project URL e a publishable key do painel Connect.

## Configurar os aplicativos

Passe as configurações em tempo de build, sem gravá-las no Git:

```bash
flutter run --dart-define=SUPABASE_URL=https://SEU-PROJETO.supabase.co --dart-define=SUPABASE_PUBLISHABLE_KEY=SUA_CHAVE_PUBLICAVEL
```

Use os mesmos valores nos apps Clientes e ADM. A publishable key pode estar no cliente apenas com RLS corretamente configurado. **Nunca use `service_role`, secret keys, senha do banco ou tokens administrativos dentro dos aplicativos.**

A classe `SupabaseConfig` permite inicialização opcional; a integração de autenticação e repositórios sincronizados será conectada em uma etapa posterior.

## Segurança inicial

- `app_profiles` associa cada usuário autenticado a um papel.
- A criação/atribuição de papéis não é aberta ao cadastro público.
- A tabela `demo_clients` só pode ser lida ou alterada por usuários autenticados com papel `owner` ou `admin`.
- Usuários anônimos não recebem acesso à tabela.
- A política não substitui auditoria nem testes de segurança antes de qualquer dado real.

Para testar o ADM, crie primeiro um usuário de demonstração pelo Supabase Auth. Depois, um proprietário autorizado deve inserir o UUID desse usuário em `app_profiles` com papel `owner`, por uma operação confiável no painel SQL. Não atribua papéis de equipe pelo app público.

## Limites e continuidade offline

O Free tem cotas, pode pausar projetos com pouca atividade e não oferece backups automáticos. A demonstração deve continuar com dados locais quando a rede ou o projeto estiver indisponível. Não use este protótipo para dados reais nem prometa disponibilidade contínua.

Referências oficiais:
- [Flutter quickstart](https://supabase.com/docs/guides/getting-started/quickstarts/flutter)
- [Planos e limites](https://supabase.com/pricing)
- [Pausa de projetos Free](https://supabase.com/docs/guides/platform/free-project-pausing)
