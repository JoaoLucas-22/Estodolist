# 📋 EsToDoList

> Organize suas tarefas, controle seus prazos e transforme planejamento em produtividade.

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Flask](https://img.shields.io/badge/Flask-000000?style=for-the-badge&logo=flask&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-06B6D4?style=for-the-badge&logo=tailwindcss&logoColor=white)

## 📖 Sobre o projeto

O **EsToDoList** é uma aplicação web de gerenciamento de tarefas desenvolvida durante as aulas do curso técnico de Desenvolvimento de Sistemas do SENAI. O projeto integra front-end, back-end e banco de dados, aplicando os conceitos de CRUD, autenticação, validação de formulários e persistência de dados.

## ✨ Funcionalidades

- [x] Login administrativo e logout com sessão.
- [x] Cadastro, listagem, edição e exclusão de tarefas (CRUD).
- [x] Confirmação antes da exclusão.
- [x] Conclusão e reabertura de tarefas.
- [x] Organização por categoria, prazo e prioridade.
- [x] Ordenação por prazo e, em seguida, prioridade.
- [x] Validação de dados e mensagens de feedback.
- [x] Interface responsiva e página de erro 404.

## 🖥️ Demonstração

### Lista de tarefas

![Lista de tarefas](docs/Lista_de_tarefas.png)

<details>
<summary>Veja as demais telas</summary>

### Login

![Login](docs/login.png)

### Cadastro de tarefas

![Cadastro](docs/cadastrar_tarefa.png)

### Reabertura de tarefas

![Reabertura](docs/reabrir.png)

</details>

## 🛠️ Tecnologias utilizadas

| Tecnologia | Finalidade |
| --- | --- |
| Python | Regras de negócio e back-end |
| Flask | Rotas, sessões e formulários |
| MySQL | Armazenamento das tarefas |
| MySQL Connector/Python | Comunicação com o banco de dados |
| HTML, CSS e Tailwind CSS | Interface responsiva |
| Jinja2 | Renderização dinâmica dos templates |

## 🚀 Como executar

### 1. Pré-requisitos

- Python 3.8 ou superior (preferencialmente uma versão atual).
- MySQL Server instalado e em execução.
- Internet para carregar o Tailwind CSS via CDN.

### 2. Instale as dependências

Abra o terminal na pasta do projeto:

```bash
python -m pip install flask mysql-connector-python
```

### 3. Configure o banco de dados

Execute o arquivo `scriptbd.sql` no MySQL Workbench para criar o banco `estodolist` e a tabela `tarefa`.

> **Atenção:** esse script apaga o banco `estodolist` caso ele já exista. Faça backup antes de executá-lo.

Opcionalmente, execute `dados_teste.sql` para inserir exemplos. Ajuste as credenciais da conexão em `database.py` de acordo com seu MySQL local.

### 4. Configure o acesso administrativo

No PowerShell, defina suas próprias credenciais e uma chave secreta aleatória antes de iniciar o sistema:

```powershell
$env:ADMIN_EMAIL = "admin@exemplo.com"
$env:ADMIN_SENHA = Read-Host "Defina sua senha"
$env:SECRET_KEY = python -c "import secrets; print(secrets.token_hex(32))"
```

### 5. Inicie a aplicação

```bash
python app.py
```

Acesse **http://127.0.0.1:5000** no navegador e entre com as credenciais configuradas.

## 📂 Estrutura do projeto

```text
EsToDoList/
├── app.py                    # Rotas e regras de negócio
├── database.py               # Conexão e operações SQL
├── teste_banco.py            # Teste de consulta ao banco
├── scriptbd.sql              # Estrutura do banco de dados
├── dados_teste.sql           # Dados de exemplo
├── templates/
│   ├── base.html
│   ├── index.html
│   ├── login.html
│   ├── formulario.html
│   ├── confirmar_exclusao.html
│   ├── erro404.html
│   └── _mensagens.html
├── static/
│   └── style.css
├── docs/                     # Capturas de tela
├── .gitignore
└── README.md
```

## 🧠 Conceitos aplicados

- **CRUD:** Create, Read, Update e Delete.
- **HTTP:** utilização dos métodos GET e POST.
- **SQL:** consultas parametrizadas e operações de persistência.
- **Validação:** nome de 5 a 30 caracteres, descrição de até 100 caracteres, categoria, prioridade e prazo válido.
- **Autenticação:** controle de acesso por sessão Flask.
- **Templates:** reaproveitamento de componentes com Jinja2.

## 🧪 Teste do banco de dados

```bash
python teste_banco.py
```

O script consulta e exibe as tarefas cadastradas no banco.

## 🔮 Melhorias futuras

- [ ] Cadastro de múltiplos usuários.
- [ ] Filtros e pesquisa de tarefas.
- [ ] Modo escuro.
- [ ] Painel com indicadores de produtividade.
- [ ] Configuração das credenciais do banco por variáveis de ambiente.
- [ ] Autenticação com senhas armazenadas de forma segura e proteção CSRF.

> Projeto educacional para execução local. Antes de publicar, revise as configurações de segurança e remova as credenciais padrão do código.

---

<div align="center">

**Desenvolvido durante o curso técnico de Desenvolvimento de Sistemas — SENAI.**

📚 Aprendendo na prática, evoluindo a cada linha de código.

</div>
