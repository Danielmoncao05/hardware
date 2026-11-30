# 🏥 HospitalTech — Gestão de Equipamentos Hospitalares

O **HospitalTech** é uma aplicação web desenvolvida para facilitar o gerenciamento de equipamentos hospitalares, centralizando informações técnicas, localização, componentes, manutenções e ocorrências em um único ambiente.

A plataforma também permite acompanhar as atividades das equipes de manutenção, organizar responsabilidades e monitorar as condições operacionais dos equipamentos.

O objetivo é proporcionar maior controle, organização e rastreabilidade, auxiliando hospitais e clínicas na gestão de seus equipamentos.

> **Importante:** O HospitalTech trabalha exclusivamente com informações técnicas e operacionais. Não realiza diagnósticos médicos e não armazena prontuários ou informações clínicas de pacientes.

---

## 1. Apresentação

### Qual problema o HospitalTech resolve?

Em hospitais e clínicas, o gerenciamento de equipamentos pode envolver diversas planilhas, documentos e registros manuais. Essa descentralização dificulta o acompanhamento das manutenções, a identificação de equipamentos com problemas e a organização das responsabilidades dos funcionários.

O HospitalTech busca solucionar esse problema oferecendo uma plataforma centralizada para acompanhar o ciclo de vida dos equipamentos e organizar as atividades de manutenção.

### Principais objetivos

- Centralizar o cadastro e as informações técnicas dos equipamentos.
- Facilitar a localização e identificação dos dispositivos.
- Acompanhar manutenções preventivas e corretivas.
- Registrar ocorrências e intervenções técnicas.
- Organizar e distribuir tarefas entre funcionários.
- Consultar históricos e relatórios operacionais.
- Monitorar a situação dos equipamentos por meio de indicadores.

### Público-alvo

- Hospitais e clínicas.
- Gestores de patrimônio.
- Profissionais de engenharia clínica.
- Técnicos de manutenção.
- Supervisores de equipes.
- Administradores responsáveis pela gestão dos equipamentos.

### Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| Python | Linguagem utilizada no desenvolvimento. |
| Reflex | Desenvolvimento da interface web. |
| Xano | API e banco de dados. |
| Resend | Serviço de envio de e-mails. |
| Git e GitHub | Versionamento e gerenciamento do projeto. |

---

## 2. Acesso ao aplicativo

**Repositório:** `https://github.com/Danielmoncao05/hardware`

### Como acessar?

1. Abra o link da aplicação no navegador.
2. Na página inicial, selecione a opção de acesso.
3. Informe seu e-mail e senha.
4. Após a autenticação, você será direcionado ao painel principal.

O acesso é realizado por meio de contas previamente cadastradas por um administrador. Não existe cadastro público de usuários.

### Contas de demonstração

| Perfil | E-mail | Senha |
|---|---|---|
| Administrador | PREENCHER | PREENCHER |
| Gestor de patrimônio | PREENCHER | PREENCHER |
| Técnico | PREENCHER | PREENCHER |
| Visualizador | PREENCHER | PREENCHER |

### Executar localmente

Para executar o projeto em ambiente local, é necessário possuir Python 3 e uma instância do Xano configurada com o backend da aplicação.

```bash
# Clonar o repositório
git clone https://github.com/Danielmoncao05/hardware

# Acessar a pasta do projeto
cd hardware

# Criar e ativar o ambiente virtual
python -m venv .venv
.venv\Scripts\activate

# Instalar as dependências
pip install -r requirements.txt

# Executar a aplicação
python -m reflex run
```

No Windows, use `python -m reflex` em vez de só `reflex`. O Controle Inteligente de Aplicativos pode bloquear o `reflex.exe` com a mensagem "Uma política de Controle de Aplicativo bloqueou este arquivo". Outra opção é dar dois cliques em `rodar.cmd` (ou rodar `rodar.cmd` no terminal): ele cria o `.venv` na primeira vez, instala as dependências e sobe o app em `http://localhost:3000`.

Configure a variável de ambiente `XANO_BASE_URL` com o endereço da API do Xano.

Variáveis adicionais:
- `HHM_TIMEZONE`: fuso horário da instituição. Padrão: `America/Sao_Paulo`.
- `XANO_*_GROUP`: identificadores dos grupos de API do Xano.

---

## 3. Perfis de usuários

O HospitalTech possui quatro perfis de acesso, cada um com responsabilidades específicas.

### Administrador

Responsável pela administração e configuração geral do sistema.

**Pode:**
- Criar e gerenciar usuários.
- Criar perfis e definir permissões.
- Gerenciar fabricantes, categorias, modelos e componentes.
- Consultar equipamentos e informações operacionais.
- Acessar relatórios.
- Consultar registros de auditoria.

### Gestor de patrimônio

Responsável pelo gerenciamento dos equipamentos e organização das manutenções.

**Pode:**
- Cadastrar e editar equipamentos.
- Gerenciar catálogos e localizações.
- Alterar status e localização dos equipamentos.
- Criar manutenções preventivas e corretivas.
- Atribuir manutenções aos técnicos.
- Registrar e acompanhar ocorrências.
- Consultar dashboards e relatórios.

### Técnico

Responsável pela execução das atividades de manutenção.

**Pode:**
- Consultar equipamentos.
- Visualizar manutenções atribuídas.
- Iniciar e concluir manutenções.
- Registrar procedimentos realizados.
- Atender e resolver ocorrências atribuídas.
- Consultar informações técnicas autorizadas.

**Atenção:** o técnico pode atualizar o estado da manutenção, mas não pode alterar diretamente o status operacional do equipamento. Essa operação exige permissão de inventário.

### Visualizador

Perfil destinado à consulta das informações disponíveis.

**Pode:**
- Consultar equipamentos.
- Visualizar fabricantes, modelos e localizações.
- Consultar manutenções e ocorrências.
- Acessar o painel e relatórios autorizados.

Possui acesso somente para leitura, sem permissão para cadastrar, editar ou excluir informações.

### Resumo de permissões

| Funcionalidade | Admin | Gestor | Técnico | Visualizador |
|---|:---:|:---:|:---:|:---:|
| Consultar informações | ✓ | ✓ | ✓ | ✓ |
| Gerenciar equipamentos e catálogos | ✓ | ✓ | — | — |
| Gerenciar manutenções | ✓ | ✓ | Atribuídas | — |
| Gerenciar ocorrências | ✓ | ✓ | Atribuídas | — |
| Consultar dashboard e relatórios | ✓ | ✓ | ✓ | ✓ |
| Gerenciar usuários e permissões | ✓ | — | — | — |
| Consultar auditoria | ✓ | — | — | — |

As permissões são verificadas diretamente no servidor, garantindo que cada usuário execute somente as operações autorizadas.

---

## 4. Funcionalidades

O sistema possui módulos que permitem acompanhar diferentes aspectos da gestão dos equipamentos hospitalares.

### 📊 Painel principal (Dashboard)

Apresenta uma visão geral dos equipamentos e das atividades de manutenção.

Principais informações:
- Quantidade de equipamentos cadastrados.
- Distribuição de equipamentos por setor.
- Próximas manutenções.
- Alertas recentes.
- Equipamentos com problemas críticos.

Também permite filtrar as informações por localização.

### 🔎 Acompanhamento de equipamentos

Permite visualizar a condição geral dos equipamentos por meio de três classificações:

- **Crítico:** equipamento que apresenta problemas que exigem atenção.
- **Atenção:** equipamento que necessita de acompanhamento.
- **OK:** equipamento sem alertas identificados pelo sistema.

O sistema também apresenta avisos em pop-up quando um equipamento passa a exigir atenção.

### 🏥 Equipamentos

Permite cadastrar, consultar e editar equipamentos hospitalares.

Cada equipamento possui informações como:
- Número de patrimônio.
- Número de série.
- Modelo e fabricante.
- Localização.
- Status operacional.
- Componentes associados.
- Histórico de manutenção.

A tela de detalhes possui abas para visualizar informações gerais, componentes e histórico.

### ⚙️ Catálogos e localizações

Permite organizar os dados utilizados no cadastro dos equipamentos:

- Fabricantes.
- Categorias.
- Modelos.
- Componentes.
- Localizações.

### 🔧 Manutenções

Permite gerenciar manutenções preventivas e corretivas.

A visualização pode ser organizada por mês e possui filtros para facilitar o acompanhamento:

- Preventivas próximas.
- Preventivas atrasadas.
- Atribuídas a mim.
- Todas as manutenções.

Também permite iniciar, concluir e cancelar atividades.

### ⚠️ Ocorrências

Permite registrar problemas técnicos identificados nos equipamentos, acompanhar o atendimento e registrar o resultado da resolução.

### 📄 Relatórios

Disponibiliza consultas consolidadas sobre:

- Inventário de equipamentos.
- Manutenções.
- Ocorrências.

Os relatórios possuem filtros e permitem exportar os resultados em formato CSV.

### 🔐 Usuários e permissões

Permite criar usuários, configurar perfis e conceder permissões de acesso.

Novos usuários recebem uma senha temporária, que deverá ser alterada no primeiro acesso.

### 📋 Auditoria

Disponível exclusivamente para administradores.

Registra informações sobre:
- Usuário responsável pela operação.
- Ação executada.
- Registro afetado.
- Data e horário da operação.

### 🌙 Tema visual

A aplicação permite alternar entre tema claro e tema escuro.

---

## 5. Manual de utilização

Esta seção apresenta os principais procedimentos para utilizar o HospitalTech, organizados de acordo com os perfis de acesso.

### 5.1. Acesso e primeiro login

<ins>Disponível para todos os perfis.</ins>

**Como entrar:**

1. Acesse a página inicial do HospitalTech.
2. Clique na opção de acesso.
3. Informe seu e-mail e senha.
4. Clique em entrar.

<ins>Primeiro acesso:</ins>

Quando uma conta é criada, o administrador fornece uma senha temporária.

1. Entre utilizando as credenciais recebidas.
2. Informe a senha temporária.
3. Defina uma nova senha com pelo menos 8 caracteres, contendo letras e números, diferente da anterior.
4. Confirme a alteração.

**Resultado:** sua conta será liberada para utilização normal do sistema.

### 5.2. Gestor de patrimônio

<ins>Consultar o painel</ins>

1. Acesse a opção **Painel**.
2. Localize o filtro de localização.
3. Selecione o setor desejado.

**Resultado:** os indicadores, próximas manutenções e alertas serão atualizados conforme a localização selecionada.

<ins>Cadastrar um equipamento</ins>

1. Acesse **Equipamentos**.
2. Clique em **Novo equipamento**.
3. Preencha as informações solicitadas, como patrimônio, número de série, modelo e localização.
4. Salve o cadastro.

**Resultado:** o equipamento será adicionado à listagem e ficará disponível para consulta.

O sistema não permite cadastrar equipamentos com números de patrimônio ou série duplicados.

<ins>Alterar status ou localização</ins>

1. Acesse **Equipamentos**.
2. Selecione o equipamento desejado.
3. Utilize a opção **Alterar status** ou **Mover**.
4. Informe o novo status ou localização.
5. Caso selecione "fora de serviço" ou "descomissionado", informe o motivo.

**Resultado:** a alteração será registrada no histórico do equipamento.

**Atenção:** o descomissionamento é definitivo e não pode ser desfeito.

<ins>Abrir uma manutenção corretiva</ins>

1. Acesse o **Painel**.
2. Localize a seção de equipamentos com problemas críticos.
3. Utilize a opção de abrir manutenção corretiva.
4. Informe os dados necessários.
5. Atribua a manutenção a um técnico.

**Resultado:** a manutenção ficará registrada e disponível para o técnico responsável.

### 5.3. Técnico

<ins>Consultar manutenções atribuídas</ins>

1. Acesse **Manutenções**.
2. Selecione o filtro **Atribuídas a mim**.
3. Consulte as atividades disponíveis.

**Resultado:** serão exibidas as manutenções vinculadas ao seu usuário.

<ins>Executar uma manutenção</ins>

1. Selecione a manutenção desejada.
2. Clique em **Iniciar**.
3. Execute a atividade técnica.
4. Ao finalizar, clique em **Concluir**.
5. Preencha os detalhes solicitados sobre o serviço realizado.

**Resultado:** a manutenção será marcada como concluída e adicionada ao histórico do equipamento.

O sistema não permite concluir ou cancelar uma manutenção sem o preenchimento das informações obrigatórias.

<ins>Resolver uma ocorrência</ins>

1. Acesse **Ocorrências**.
2. Localize a ocorrência atribuída.
3. Clique em **Iniciar atendimento**.
4. Após realizar a intervenção, selecione **Resolver ocorrência**.
5. Informe o resultado do atendimento.

**Resultado:** a ocorrência será encerrada e deixará de aparecer nos alertas do painel.

### 5.4. Administrador

<ins>Criar um usuário</ins>

1. Acesse **Usuários e perfis**.
2. Clique em **Criar usuário**.
3. Informe os dados solicitados.
4. Defina uma senha temporária.
5. Selecione o perfil de acesso.
6. Confirme o cadastro.

**Resultado:** a conta será criada e o funcionário poderá acessar o sistema após alterar sua senha no primeiro login.

**Importante:** o administrador não consegue redefinir a senha de uma conta existente. Nesse caso, o próprio usuário deverá utilizar a opção **Esqueci minha senha**.

<ins>Gerenciar perfis e permissões</ins>

1. Acesse **Usuários e perfis**.
2. Selecione **Criar perfil** ou escolha um perfil existente.
3. Conceda ou remova as permissões desejadas.
4. Salve as alterações.

**Resultado:** as novas permissões serão aplicadas aos usuários vinculados ao perfil nas operações seguintes.

O perfil `administrator` não pode ser desativado. Perfis que possuam usuários ativos também não podem ser desativados.

<ins>Consultar auditoria</ins>

1. Acesse **Relatórios**.
2. Entre na aba **Auditoria**.
3. Consulte os registros disponíveis.

**Resultado:** será apresentada uma lista com as ações executadas, os usuários responsáveis, os registros afetados e os respectivos horários.

Os registros de auditoria não podem ser editados.

### 5.5. Visualizador

O visualizador possui acesso somente para consulta.

1. Entre no sistema.
2. Acesse o **Painel** para visualizar os indicadores.
3. Consulte **Equipamentos** para visualizar informações técnicas.
4. Acesse **Manutenções** e **Ocorrências** para acompanhar os registros.
5. Utilize **Relatórios** para consultar informações consolidadas.

**Resultado:** todas as informações autorizadas poderão ser visualizadas, mas nenhuma operação de criação, edição ou exclusão será permitida.

### 5.6. Relatórios e exportação

<ins>Disponível para perfis com acesso aos relatórios.</ins>

1. Acesse **Relatórios**.
2. Escolha o tipo de relatório:
   - Inventário.
   - Manutenções.
   - Ocorrências.
3. Aplique os filtros desejados.
4. Clique em **Exportar CSV**.

**Resultado:** será baixado um arquivo CSV contendo os mesmos registros apresentados na tela, respeitando os filtros aplicados.

### 5.7. Recuperação de senha

<ins>Disponível para todos os usuários.</ins>

1. Na tela de login, clique em **Esqueci minha senha**.
2. Informe seu e-mail.
3. Acesse o link enviado para sua caixa de entrada.
4. Defina uma nova senha.

**Resultado:** sua senha será atualizada e você poderá acessar o sistema normalmente.

O link de recuperação possui uso único e validade de 60 minutos.

---

## 6. Exemplos de utilização

Os cenários abaixo demonstram como o HospitalTech pode auxiliar nas atividades do cotidiano hospitalar.

### Cenário 1 — Equipamento com problema crítico

**Situação:** um equipamento apresenta uma falha técnica e precisa passar por manutenção corretiva.

**Etapas:**

1. O gestor identifica o equipamento na seção de problemas críticos do painel.
2. Abre uma manutenção corretiva.
3. Atribui a atividade a um técnico.
4. O técnico acessa suas manutenções atribuídas.
5. Inicia o atendimento e realiza o procedimento.
6. Conclui a manutenção e resolve a ocorrência.

**Resultado esperado:** o serviço fica registrado no histórico do equipamento e sua condição pode voltar a ser classificada como OK, desde que não existam outros alertas.

### Cenário 2 — Manutenção preventiva atrasada

**Situação:** o gestor precisa identificar equipamentos com manutenções preventivas pendentes.

**Etapas:**

1. Acesse **Manutenções**.
2. Selecione **Preventivas atrasadas**.
3. Consulte os equipamentos apresentados.
4. Atribua as atividades aos técnicos responsáveis.
5. Acompanhe a execução.
6. Acesse **Relatórios** para exportar os registros em CSV.

**Resultado esperado:** o gestor consegue identificar as atividades atrasadas e organizar sua distribuição entre os funcionários.

### Cenário 3 — Cadastro de um novo funcionário

**Situação:** um hospital precisa conceder acesso a um novo técnico de manutenção.

**Etapas:**

1. O administrador acessa **Usuários e perfis**.
2. Cria uma nova conta.
3. Define uma senha temporária.
4. Seleciona o perfil Técnico.
5. O funcionário recebe as credenciais.
6. Realiza o primeiro acesso e altera a senha.

**Resultado esperado:** o novo funcionário terá acesso às funcionalidades correspondentes ao perfil Técnico.

---

## 7. Limitações conhecidas

O HospitalTech possui algumas restrições funcionais e técnicas que devem ser consideradas durante sua utilização.

| Limitação | Descrição |
|---|---|
| Cadastro de usuários | Não existe cadastro público. As contas são criadas por administradores. |
| Dados clínicos | O sistema não possui funcionalidades para armazenar dados de pacientes ou prontuários. |
| Recuperação de senha | Depende da configuração do serviço de e-mail Resend no Xano. |
| Limite de requisições | O plano gratuito do Xano possui limite de 10 requisições a cada 20 segundos. |
| Sessões | Por padrão, reiniciar o servidor desconecta os usuários. Para múltiplos processos é necessário configurar Redis. |
| Filtro por localização | Considera somente equipamentos vinculados diretamente à localização selecionada, sem incluir sublocalizações. |
| Manutenções recorrentes | O sistema sugere a próxima manutenção preventiva, mas não realiza seu agendamento automaticamente. |
| Descomissionamento | A desativação definitiva de um equipamento não pode ser desfeita. |
| Responsividade | A interface é otimizada para computadores e tablets. |
| Backup e restauração | Os testes de recuperação e rollback ainda estão pendentes. |

### Considerações sobre a utilização

- A recuperação de senha poderá apresentar erro caso o serviço de envio de e-mails não esteja configurado.
- A realização de muitas requisições em sequência poderá causar lentidão devido às limitações do plano do Xano.
- O encerramento ou reinício do servidor poderá exigir que os usuários realizem novamente o login.
- O filtro de localização não considera automaticamente os equipamentos registrados em sublocalizações.

---

**HospitalTech — Gestão de Equipamentos Hospitalares**

*Uma plataforma para centralizar informações, organizar manutenções e facilitar a gestão dos equipamentos hospitalares.*
