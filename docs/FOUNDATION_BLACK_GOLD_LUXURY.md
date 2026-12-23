# Roger's Barber — Fundação do Produto

> Documento-base de produto, experiência visual e arquitetura. Este repositório é público: nunca incluir credenciais, tokens, chaves privadas, dados reais de clientes ou segredos de infraestrutura.

## 1. Visão do produto

A Roger's Barber será entregue em dois aplicativos distintos, conectados ao mesmo backend:

- **Roger's Barber — Clientes:** cadastro público de clientes, descoberta de serviços e profissionais, pedidos de agendamento, histórico, fidelidade e comprovantes.
- **Roger's Barber — ADM:** ambiente restrito para proprietário, administradores autorizados e barbeiros, com permissões diferentes por função.

As interfaces e permissões são separadas. O backend e os dados operacionais são compartilhados, com autorização aplicada no servidor — nunca apenas escondendo botões na interface.

## 2. Identidade visual obrigatória — Black Gold Luxury

A identidade premium é requisito estrutural do produto, não uma camada decorativa opcional.

### Paleta e materiais

- Preto profundo como base.
- Dourado metálico para destaque, estados importantes e detalhes de marca.
- Aço escovado e superfícies escuras texturizadas como materiais de apoio.
- Reflexos, sombras, relevos e iluminação dourada com uso controlado.
- Contraste alto e estados de foco/seleção claramente legíveis.

Evitar aparência genérica, excesso de brilho, dourado chapado em toda a tela ou painéis com efeito de vidro como linguagem dominante.

### Brasão e imagens

- O brasão oficial RB aprovado é a referência principal da marca: escudo preto e dourado, coroa, monograma RB, tesoura e navalha, ornamentos e assinatura ROGER'S BARBER.
- Criar versões de uso: brasão completo, versão compacta RB para ícone e versões monocromáticas para fundos e tamanhos reduzidos.
- A abertura cinematográfica deve apresentar o brasão em 3D, com luz/reflexos dourados, profundidade e partículas discretas; incluir opção PULAR. Aberturas seguintes devem ser rápidas.
- Usar imagens cinematográficas de alta qualidade para categorias de serviços e especialidades dos barbeiros. A imagem do profissional pode representar sua especialidade; não exigir retrato individual.
- Não substituir o brasão aprovado por um logotipo genérico nem usar imagens provisórias como se fossem assets finais.
- Registrar origem, licença, créditos e variantes de cada asset antes de publicação.

### Tipografia

- Sistema tipográfico premium com uma família de destaque elegante e marcante para títulos e uma família altamente legível para textos, formulários e dados.
- Números, preços, horários e indicadores devem ter leitura rápida e alinhamento consistente.
- Testar pesos, espaçamento e escalas em telas pequenas; não sacrificar legibilidade por estilo.
- Só incorporar fontes com licença compatível com distribuição comercial e registrar a licença no repositório.

### Ícones

- Conjunto coerente de ícones personalizados ou de uma biblioteca consistente, com desenho refinado e linguagem visual uniforme.
- Dourado para ações e destaques; tons neutros para informação secundária; estados de alerta e erro devem continuar distinguíveis sem depender apenas da cor.
- Evitar misturar estilos, espessuras de traço ou ícones emoji como substitutos da iconografia do produto.

### Movimento e som

- Animações cinematográficas nos momentos especiais e transições suaves nas tarefas cotidianas.
- Microinterações refinadas em botões, seleções, confirmações e estados de carregamento.
- Efeitos sonoros opcionais: abertura metálica do brasão, confirmações discretas, conclusão de atendimento e alertas administrativos.
- Controles de volume/silêncio, respeito ao modo silencioso e às preferências do dispositivo.
- Opção de reduzir movimento e otimização para aparelhos modestos, incluindo Moto E20.

## 3. Experiência do cliente

- Tela inicial com brasão, boas-vindas, ação principal **AGENDAR HORÁRIO**, profissionais em destaque, serviços populares, próximo agendamento e ofertas/fidelidade.
- Fluxo de agendamento: escolher serviços, escolher profissional específico ou qualquer profissional disponível, selecionar data em calendário visual e escolher horário disponível em cartões.
- Mostrar indisponibilidades e estados de solicitação pendente/confirmada com clareza.
- Um pedido só se torna reserva confirmada após aprovação do ADM ou barbeiro responsável.
- Serviços combinados devem somar duração e preço e validar a habilitação e disponibilidade do profissional.
- Histórico, comprovantes, avaliações após atendimento concluído, perfil, pontos, indicações e preferências de lembretes.
- Cancelamento e reagendamento são solicitações sujeitas às regras e à decisão configuradas pela administração.

## 4. Experiência da equipe

- Contas de barbeiros e administradores são provisionadas por proprietário ou pessoa autorizada; não há cadastro público de equipe.
- Proprietário possui controle integral e proteção reforçada. Administradores recebem permissões configuráveis, limitadas pelo proprietário.
- Barbeiro acessa sua agenda, solicitações autorizadas, atendimentos, registros de recebimento e consumo de materiais permitido; não acessa o financeiro geral nem altera preços, descontos, comissões ou regras financeiras.
- Painel administrativo gerencia agenda, catálogo, equipe, clientes, promoções, fidelidade, estoque, relatórios, auditoria e configurações conforme a função.

## 5. Regras de negócio essenciais

- Estados de agendamento: solicitado/pendente, aprovado/confirmado, recusado, alteração sugerida, cancelamento solicitado e concluído, conforme fluxo definido.
- Aprovação deve validar disponibilidade de forma atômica no backend para impedir dupla reserva.
- Não liberar automaticamente um horário confirmado apenas porque o horário passou; liberar somente após conclusão, cancelamento ou ação autorizada.
- Notificar a equipe quando houver novo pedido. Notificar o cliente da confirmação somente após aprovação. Outros avisos ao cliente respeitam as preferências e autorizações definidas.
- Pagamentos aceitos: PIX antecipado, PIX na hora, dinheiro, débito e crédito. Pagamento antecipado é opcional.
- Não há comissão de barbeiros. Valores e regras financeiras são definidos pela administração.
- Comprovante digital após pagamento confirmado, com identificação da barbearia, cliente, serviços, profissional, valores, forma, data/hora e identificador.
- Fidelidade, indicações, promoções, cancelamentos e lembretes usam regras configuráveis; não fixar valores ou percentuais sem decisão do proprietário.

## 6. Segurança, auditoria e proteção da conta

- Autenticação e autorização por função verificadas no backend.
- Conta do proprietário protegida contra exclusão, desativação ou tomada por ADM/barbeiro; operações críticas exigem autenticação adicional e auditoria.
- Biometria opcional usa os mecanismos seguros do sistema operacional; o app não coleta nem armazena dados biométricos brutos.
- Senhas nunca são armazenadas em texto puro; usar mecanismo moderno de hash de senha com salt e parâmetros adequados.
- Aplicar privilégio mínimo, sessões individuais, expiração/revogação de sessão e validação de autorização em cada operação sensível.
- Proteger dados em trânsito com TLS e dados armazenados com criptografia apropriada, conforme capacidades do backend e do provedor escolhido.
- Não registrar senhas, tokens, dados completos de pagamento ou informações pessoais desnecessárias em logs.
- Dados pessoais e financeiros não devem aparecer em logs públicos, commits, exemplos ou capturas.
- Registrar trilha de auditoria para autenticações, falhas de acesso, alterações de permissões, mudanças de preço/configuração, operações financeiras, gestão de equipe, exportações, backups e restaurações.
- Cada evento de auditoria deve registrar, quando aplicável: ator/conta, ação, recurso afetado, data/hora do servidor, resultado e identificador de correlação. Evitar armazenar segredos ou conteúdo pessoal excessivo.
- A trilha de auditoria deve ter acesso restrito, proteção contra alteração/exclusão por usuários comuns e retenção configurável conforme requisitos legais e operacionais.
- Operações críticas devem exigir confirmação explícita e, quando aplicável, reautenticação; apresentar claramente o que será alterado antes da confirmação.
- Exclusões de registros importantes devem priorizar arquivamento/soft delete e possibilidade de recuperação, em vez de remoção física imediata. Exceções e prazos de retenção serão definidos conforme obrigações legais.
- O endereço comercial aparece somente no rodapé, configurável pelo ADM; não solicitar localização automática do cliente.
- WhatsApp e endereço são dados configuráveis no painel administrativo.

## 7. Política de backup e recuperação

### Rotina de backup

- Executar backup automático diário do conjunto de dados operacionais e configurações necessárias à recuperação do serviço.
- Disponibilizar ao proprietário/ADM autorizado a opção de iniciar backup manual sob demanda.
- O backup manual deve apresentar estado da operação (solicitado, em andamento, concluído ou falhou), horário, escopo e resultado; não informar sucesso antes da confirmação do backend.
- Manter histórico consultável de execuções, incluindo data/hora, tipo (automático ou manual), resultado, tamanho quando disponível e identificador da cópia.
- Definir retenção e quantidade de cópias somente após avaliar custos, volume e exigências legais; não fixar prazo ou limite sem essa decisão.
- Armazenar cópias separadas do ambiente principal, com acesso restrito e criptografia em trânsito e repouso. Credenciais/chaves de backup não podem ficar no aplicativo nem no repositório público.
- Proteger cópias contra alteração ou exclusão indevida; avaliar versionamento, retenção imutável ou mecanismo equivalente oferecido pelo provedor escolhido.
- Backups devem abranger dados, configurações e metadados essenciais; arquivos de mídia devem ter política própria de cópia e verificação de integridade.
- Nunca incluir segredos de infraestrutura ou credenciais exportadas em arquivos de backup acessíveis ao cliente.

### Recuperação e restauração

- Permitir que somente o proprietário ou função explicitamente autorizada solicite restauração.
- Antes de restaurar, exigir reautenticação/confirmacão reforçada, exibir a cópia selecionada, data, escopo e impacto esperado.
- Criar uma cópia de segurança do estado atual antes de iniciar restauração, sempre que tecnicamente possível.
- Executar restauração de forma controlada, validando integridade, compatibilidade de versão e consistência referencial antes de liberar o sistema.
- Registrar início, responsável, origem, resultado e eventuais falhas da restauração na auditoria.
- Não sobrescrever silenciosamente dados mais recentes; apresentar o impacto e exigir confirmação explícita.
- Testar periodicamente restaurações em ambiente isolado, sem afetar dados de produção.
- Definir objetivos de recuperação (RPO/RTO), frequência de testes e retenção após escolha do backend e avaliação de custos. Não prometer recuperação instantânea ou perda zero de dados sem validação técnica.

## 8. Diretrizes técnicas e de qualidade

A tecnologia de interface escolhida é **Flutter (Dart)** para os dois aplicativos, compartilhando uma única base de código multiplataforma para Android e iOS. Serão dois aplicativos/produtos separados — Clientes e ADM — com identidade, navegação, permissões e distribuição próprias, mas com componentes visuais e lógica comum reutilizáveis quando apropriado. O backend será compartilhado e independente dos aplicativos; sua tecnologia e hospedagem serão definidas em uma etapa própria.

- Não acoplar regras de negócio à interface.
- Modelar permissões e transições de estado explicitamente.
- Evitar duplicação entre os dois aplicativos sem misturar suas experiências ou permissões.
- Validar concorrência de agendamentos, integridade financeira, recuperação de backup e isolamento de dados.
- Testar legibilidade, navegação, desempenho e animações em Android de entrada e planejar compatibilidade iOS.
- Preservar decisões aprovadas; não remover funcionalidades existentes sem autorização.

## 9. Estrutura de assets planejada

Quando os arquivos finais forem incorporados, manter uma organização previsível:

- `assets/brand/` — brasão, monograma, variações e regras de uso.
- `assets/images/services/` — imagens cinematográficas dos serviços.
- `assets/images/specialties/` — imagens temáticas das especialidades.
- `assets/icons/` — iconografia da marca.
- `assets/audio/` — efeitos sonoros opcionais.
- `assets/fonts/` — fontes licenciadas e respectivos arquivos de licença.

Os diretórios e assets binários serão adicionados quando os arquivos finais aprovados estiverem disponíveis. Não criar imagens fictícias nem substituir a referência oficial por placeholders.

## 10. Stack escolhida e decisões pendentes

### Aplicativos

- **Flutter + Dart** para Android e iOS, com uma base de código compartilhada.
- Dois aplicativos separados: Clientes e ADM. Não será um único app com todos os perfis misturados.
- Componentes compartilhados para design system, acessibilidade, validações e integrações comuns; fluxos e autorização permanecem separados por produto e função.
- Usar recursos nativos por plugins/canais Flutter quando necessário (biometria, notificações, armazenamento seguro, áudio e recursos de plataforma).
- Construir a experiência visual premium com componentes Flutter próprios, animações controladas e imagens otimizadas; preservar fluidez em aparelhos de entrada como Moto E20.

### Backend

**Backend de referência: Supabase com PostgreSQL, inicialmente apenas no plano gratuito e para demonstração.** O projeto não deve exigir contratação, assinatura ou despesa recorrente durante a fase de protótipo e apresentação comercial.

### Estratégia sem custos nesta fase

- Começar com dados fictícios e ambiente de demonstração; não inserir dados reais de clientes, pagamentos ou credenciais.
- Usar o nível gratuito do Supabase somente dentro dos limites vigentes, sem habilitar recursos pagos, upgrades automáticos ou serviços externos faturáveis.
- Construir os dois aplicativos para demonstração com autenticação de teste e perfis fictícios. Se o backend gratuito não estiver disponível, pausado ou atingir limites, manter um modo de demonstração local com dados simulados, claramente separado de qualquer operação real.
- Não prometer disponibilidade contínua, backups diários gerenciados, recuperação garantida ou uso em produção no plano gratuito. Verificar os limites e condições oficiais antes de cada publicação de demonstração.
- Não adicionar cartão ou método de pagamento para habilitar serviços pagos. Alertas de limite e custos devem ser tratados como bloqueio: parar a operação que possa gerar cobrança e pedir autorização expressa do proprietário antes de qualquer upgrade.

### Arquitetura preparada para evolução

- **PostgreSQL:** modelo relacional compartilhado para clientes, equipe, serviços, agenda, reservas, pagamentos fictícios, estoque, fidelidade e auditoria.
- **Supabase Auth:** autenticação de demonstração; cadastro público cria somente perfil de cliente. Contas de equipe são provisionadas por fluxo administrativo protegido.
- **Row Level Security (RLS):** políticas de acesso por função aplicadas no banco, mesmo em protótipo.
- **Supabase Storage:** somente assets públicos aprovados e arquivos fictícios nesta fase; evitar armazenar documentos pessoais ou comprovantes reais.
- **Edge Functions e funções SQL/RPC:** manter regras críticas no servidor quando o ambiente gratuito permitir; para demonstrações offline, usar dados simulados sem simular segurança ou processamento financeiro real.
- **Flutter:** integração por `supabase_flutter`. Nunca distribuir chaves privilegiadas, senhas de banco ou segredos nos aplicativos.
- **Notificações:** demonstrar visualmente notificações com dados simulados; não configurar serviços que possam gerar cobrança sem autorização.

### Dados de demonstração editáveis

- Disponibilizar uma área de demonstração nos dois aplicativos, com registros inteiramente fictícios e identificados visualmente como **DEMONSTRAÇÃO**.
- Permitir ao proprietário/ADM inserir, editar e excluir amostras de clientes, barbeiros, especialidades, serviços, horários, solicitações de agendamento, atendimentos, pagamentos simulados, produtos de estoque, promoções e movimentações demonstrativas.
- Incluir um conjunto inicial de dados fictícios para apresentar os principais fluxos, sem obrigar o usuário a manter os exemplos: clientes e profissionais de teste, serviços e preços ilustrativos, agendas, pedidos pendentes/aprovados/recusados, histórico, pontos, estoque e relatórios.
- Permitir restaurar os dados de demonstração ao estado inicial ou limpar a demonstração, com confirmação antes de apagar alterações feitas pelo usuário.
- Separar os dados de demonstração dos dados de qualquer futura operação real por ambiente/base de dados distintos; nunca converter amostras em cadastros reais automaticamente.
- Não usar nomes, telefones, e-mails, documentos, fotos ou dados de pessoas reais sem autorização. Telefones e e-mails de exemplo devem ser claramente fictícios e não encaminhar mensagens ou notificações reais.
- Pagamentos, comprovantes, notificações, relatórios e auditoria do modo demonstração devem ser simulados e identificados como tal; não processar PIX/cartões nem gerar cobranças.
- O usuário poderá personalizar os exemplos durante a apresentação, testar cenários e reiniciar a demonstração sem afetar o código-fonte ou configurações do produto.

### Quando houver comprador ou autorização para produção

Só então avaliar plano pago, hospedagem, domínio, notificações reais, armazenamento de mídia, backups externos, monitoramento, suporte e requisitos legais. Apresentar estimativa atualizada de custos e obter autorização explícita antes de contratar ou ativar qualquer serviço faturável. A migração deve preservar o modelo de dados e as regras de negócio, sem exigir reconstrução dos aplicativos.

**Importante:** esta escolha não cria nem conecta um projeto Supabase. Nenhuma conta paga, assinatura ou serviço faturável está autorizado nesta etapa. O protótipo não deve ser usado para operação comercial real ou guardar dados reais até que infraestrutura, segurança, backup e conformidade sejam contratados e validados.

### Qualidade e entrega

- Validar builds e fluxos em Android e iOS, incluindo acessibilidade, desempenho e consumo de memória.
- Manter configuração e segredos fora do repositório público; usar variáveis protegidas e serviços de configuração apropriados.
- Não inserir dados reais de clientes no GitHub.
- Definir publicação e distribuição separadamente para cada aplicativo.
