# Roger's Barber — Dados de demonstração e editor no ADM

Este documento define como o proprietário poderá montar e personalizar a demonstração comercial sem editar código.

## 1. Objetivo e isolamento

- O modo demonstração usa exclusivamente dados fictícios e exibe um indicador persistente **DEMONSTRAÇÃO**.
- Os dados de demonstração ficam isolados do ambiente de produção futuro. Não existe conversão automática de amostras em registros reais.
- A demonstração deve funcionar localmente mesmo quando o backend gratuito estiver indisponível, pausado ou sem cota.
- Nenhuma ação de demonstração envia mensagens, notificações, e-mails ou cobranças reais.

## 2. Editor de dados no aplicativo ADM

Criar uma área **Demonstração > Gerenciar amostras**, acessível ao proprietário e aos perfis ADM explicitamente autorizados. O editor deve oferecer formulários visuais, validação, pesquisa, filtros e confirmação para ações destrutivas.

O proprietário/ADM autorizado poderá criar, consultar, editar, arquivar e excluir amostras destas categorias:

- Clientes fictícios: nome de demonstração, contato fictício, observações não sensíveis e status.
- Barbeiros fictícios: nome de exibição, imagem/arte temática, especialidades, serviços habilitados e agenda demonstrativa.
- Serviços: nome, categoria, descrição, duração, preço ilustrativo, imagem e profissionais habilitados.
- Agendamentos: cliente, serviços, profissional, data, horário, duração e estado do fluxo.
- Atendimentos: serviços executados, profissional, horários e estado de conclusão.
- Pagamentos simulados: modalidade, valor ilustrativo, estado e data; nunca iniciar transação real.
- Estoque: produtos, quantidades fictícias, entradas, saídas e alertas.
- Fidelidade e promoções: pontos, cupons, indicações e recompensas demonstrativas, com regras ajustáveis.
- Configurações de apresentação: horários de funcionamento, feriados e bloqueios de agenda de demonstração.

## 3. Conjunto inicial de amostras

Na primeira execução, oferecer a opção **Carregar demonstração pronta**. O conjunto inicial deve conter dados claramente fictícios e variados para percorrer os fluxos:

- Clientes de exemplo com perfis e históricos diferentes.
- Barbeiros com especialidades e agendas distintas.
- Catálogo de serviços com durações e preços explicitamente ilustrativos.
- Agendamentos pendentes, confirmados, recusados e com alteração sugerida.
- Atendimentos concluídos e comprovantes marcados como simulados.
- Estoque com níveis normais e baixos.
- Exemplos de pontos, cupons, indicações e relatórios.

A carga inicial deve ser opcional, idempotente e não duplicar registros quando acionada novamente. O usuário pode personalizar ou remover as amostras.

## 4. Ações de manutenção

Disponibilizar ações separadas e claras:

1. **Carregar amostras iniciais:** adiciona o conjunto padrão sem duplicar dados já carregados.
2. **Adicionar amostra:** abre o formulário da categoria escolhida.
3. **Editar amostra:** salva alterações com validação e registro no histórico demonstrativo.
4. **Arquivar ou excluir:** solicita confirmação e informa os efeitos relacionados.
5. **Restaurar demonstração:** substitui alterações do conjunto demonstrativo pelo estado inicial, após mostrar o impacto e pedir confirmação.
6. **Limpar demonstração:** remove somente os dados de demonstração, após confirmação reforçada; nunca afeta configurações do app, código ou dados de produção.

Quando houver relações entre registros, impedir exclusões que deixem dados inconsistentes ou oferecer arquivamento em vez de apagar. A restauração deve operar apenas no escopo de demonstração.

## 5. Regras de segurança e integridade

- Nunca utilizar dados pessoais reais, mesmo em exemplos aparentemente plausíveis. Contatos devem ser reservados/inequivocamente fictícios e não funcionais.
- Não usar credenciais reais nos perfis de demonstração. Acesso de teste deve ser claramente separado das contas protegidas de proprietário, ADM e barbeiros.
- O cadastro público do app Clientes não pode criar usuários com privilégios de equipe.
- No modo demonstração, todos os valores financeiros, pagamentos, recibos, notificações e eventos são simulados e identificados visualmente.
- Não integrar gateway PIX/cartão, envio de WhatsApp, SMS, e-mail, push real ou serviços faturáveis para executar as amostras.
- Validar campos, datas, duração, preço ilustrativo, vínculos e transições de estado. Agendamentos concorrentes devem seguir as mesmas regras de consistência demonstradas, sem alegar que a demonstração processa transações financeiras reais.
- Restringir editor e ações de limpeza/restauração a perfis autorizados; registrar quem alterou cada amostra no histórico local demonstrativo.
- Não guardar tokens, senhas ou segredos no conjunto de dados, no app ou no repositório público.

## 6. Experiência e apresentação

- A interface do editor deve seguir Black Gold Luxury, mantendo legibilidade em telas pequenas e acessibilidade.
- Os formulários devem ser simples, com pré-visualização quando houver imagem, serviço ou perfil.
- Mostrar claramente quando um valor é ilustrativo e quando uma operação é simulada.
- Oferecer um atalho **Visualizar como cliente** e **Visualizar como barbeiro** usando perfis de demonstração, sem conceder permissões reais nem sair do ambiente demonstrativo.
- A demonstração deve poder ser reiniciada rapidamente entre apresentações comerciais.

## 7. Critérios de aceite

- O proprietário consegue adicionar e editar amostras pelo ADM sem modificar código.
- O app Clientes reflete os dados fictícios compartilhados com a demonstração do ADM.
- É possível demonstrar o ciclo de solicitação, aprovação, conclusão e pagamento simulado.
- Carregar novamente as amostras padrão não cria duplicatas.
- Restaurar ou limpar a demonstração não altera dados fora do escopo demonstrativo.
- Nenhuma amostra dispara comunicação ou cobrança real.
- O modo local continua demonstrável sem depender de disponibilidade contínua do backend gratuito.

## 8. Limite de escopo desta etapa

Este documento especifica o comportamento a implementar. Não representa funcionalidades já compiladas ou entregues. A implementação deve ocorrer em etapas verificáveis, preservando as decisões da fundação do produto.