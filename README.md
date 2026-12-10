<div align="center">

# EsToDoList

**Organize tarefas, acompanhe prazos e escolha suas prioridades.**

Projeto do curso Técnico em Desenvolvimento de Sistemas · SESI/SENAI Itapeva

[**Abrir o site**](https://estodolist-gamma.vercel.app) · [Publicação e configuração](docs/DEPLOY.md) · [Código-fonte](https://github.com/JoaoLucas-22/Estodolist)

![Python](https://img.shields.io/badge/Python-3776AB?style=flat&logo=python&logoColor=white)
![Flask](https://img.shields.io/badge/Flask-101827?style=flat&logo=flask&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=flat&logo=postgresql&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-181818?style=flat&logo=supabase)
![Vercel](https://img.shields.io/badge/Vercel-000000?style=flat&logo=vercel)

</div>

## Sobre

O EsToDoList reúne tarefas de estudo e do dia a dia em uma lista com categoria, descrição, prazo, prioridade e status. O sistema foi desenvolvido para praticar rotas Flask, templates, validação de formulários, operações SQL e publicação de uma aplicação com banco na nuvem.

A versão publicada usa **PostgreSQL no Supabase** e **Flask na Vercel**. O acesso depende do login configurado pelo responsável pelo projeto.

## Funcionalidades

- Login, logout e proteção das páginas por sessão.
- Cadastro e edição com validação de nome, descrição, categoria, prazo e prioridade.
- Listagem de tarefas e contador de pendências.
- Conclusão e reabertura de tarefas.
- Exclusão com tela de confirmação.
- Interface com Tailwind CSS e layout adaptável.

## Telas

Capturas da versão local registradas durante o desenvolvimento.

| Login | Lista de tarefas |
| --- | --- |
| <img src="docs/prints/login.png" alt="Tela de login" width="260"> | <img src="docs/prints/tarefas.png" alt="Lista de tarefas" width="260"> |

| Cadastro | Tarefa concluída |
| --- | --- |
| <img src="docs/prints/formulario.png" alt="Formulário de nova tarefa" width="260"> | <img src="docs/prints/concluida.png" alt="Tarefa concluída com opção de reabrir" width="260"> |

## Tecnologias

| Parte | Tecnologia |
| --- | --- |
| Back-end | Python e Flask |
| Templates | HTML e Jinja |
| Estilo | Tailwind CSS por CDN e CSS local |
| Banco atual | PostgreSQL no Supabase |
| Acesso ao banco | Psycopg 3 e consultas parametrizadas |
| Configuração local | python-dotenv |
| Hospedagem | Vercel |
| Versionamento | Git e GitHub |

## Executar no computador

Requer Python 3 com suporte às dependências do projeto, Git e um projeto Supabase com a tabela criada.

### 1. Baixar e instalar

```powershell
git clone https://github.com/JoaoLucas-22/Estodolist.git
cd Estodolist
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

### 2. Preparar o banco

No **SQL Editor** do projeto Supabase, execute [supabase.sql](supabase.sql). Esse é o script da versão atual; o script MySQL antigo está guardado em [docs/legacy](docs/legacy/README.md).

### 3. Configurar o ambiente

```powershell
Copy-Item .env.example .env
```

Edite o arquivo local `.env`:

| Variável | O que preencher |
| --- | --- |
| `SECRET_KEY` | Chave longa e aleatória para a sessão |
| `ADMIN_EMAIL` | E-mail escolhido para entrar no sistema |
| `ADMIN_SENHA` | Senha de acesso ao sistema |
| `DATABASE_URL` | Conexão PostgreSQL do Transaction pooler, porta 6543, com `sslmode=require` |

Para gerar uma chave:

```powershell
.\.venv\Scripts\python.exe -c "import secrets; print(secrets.token_hex(32))"
```

O `.env` é privado e está no `.gitignore`. O `.env.example` contém somente exemplos.

### 4. Iniciar

```powershell
.\.venv\Scripts\python.exe app.py
```

Abra **http://localhost:5000**. Entre com o e-mail e a senha definidos no `.env`. Para iniciar novamente, repita somente o comando acima; para parar, pressione **Ctrl + C**.

## Organização dos arquivos

| Caminho | Responsabilidade |
| --- | --- |
| `app.py` | Configuração do Flask, sessão, validação e rotas |
| `database.py` | Conexão PostgreSQL e operações com tarefas |
| `supabase.sql` | Criação da tabela e restrição da API pública |
| `requirements.txt` | Bibliotecas Python |
| `.env.example` | Modelo de configuração |
| `public/` | CSS e imagens servidos pelo site |
| `templates/` | Telas HTML, layout e mensagens |
| `docs/DEPLOY.md` | Guia de publicação e solução de erros |
| `docs/prints/` | Capturas das telas |
| `docs/legacy/` | Material da versão anterior em MySQL |

## Rotas

| Rota | Método | Função |
| --- | --- | --- |
| `/` | GET | Listar tarefas |
| `/login` | GET, POST | Mostrar o formulário e autenticar |
| `/logout` | GET | Encerrar a sessão |
| `/adicionar` | GET, POST | Cadastrar tarefa |
| `/editar/<id>` | GET, POST | Editar tarefa |
| `/concluir/<id>` | POST | Concluir tarefa |
| `/reabrir_tarefa/<id>` | POST | Voltar para pendente |
| `/excluir/<id>` | GET, POST | Confirmar e excluir tarefa |

## Banco de dados

A tabela `public.tarefa` armazena:

| Campo no SQL | Tipo | Regra |
| --- | --- | --- |
| `idTarefa` | INTEGER / identity | Chave primária |
| `nomeTarefa` | VARCHAR(30) | Obrigatório |
| `descricao` | VARCHAR(100) | Opcional |
| `categoria` | VARCHAR(30) | Obrigatório |
| `dataPrazo` | DATE | Obrigatório |
| `prioridade` | VARCHAR(5) | ALTA, MEDIA ou BAIXA |
| `status` | VARCHAR(15) | Pendente, Concluída ou Não realizada |

Os identificadores sem aspas são normalizados para minúsculas pelo PostgreSQL. As consultas usam aliases como `nome_tarefa` e `data_prazo` para entregar os dados aos templates.

A conexão do Flask é feita diretamente com PostgreSQL; o projeto não usa a Data API do Supabase. O script habilita RLS e revoga o acesso dos papéis `anon` e `authenticated` à tabela.

## Reabrir uma tarefa

A função `reabrir_tarefa` executa um `UPDATE` parametrizado que muda o status para `Pendente`. A rota `/reabrir_tarefa/<id>` consulta a tarefa antes de tentar a alteração e recebe POST. O template apresenta o botão quando o status é diferente de `Pendente`.

## Validação e limites

Na publicação de 10/12/2026 foram verificados login, cadastro no Supabase, edição, conclusão, exclusão e logout. O registro temporário usado no teste foi removido.

- Existe um único login configurado por ambiente; não há cadastro de usuários ou listas individuais.
- Busca por nome ainda é uma ideia para evolução, não uma funcionalidade implementada.
- O banco depende de conexão com a internet; redes que restringem a porta 6543 podem prejudicar o teste local.
- Os estilos do Tailwind usam CDN e dependem de acesso à internet.

## Contexto acadêmico

**Autor:** João Lucas de Oliveira Pimentel  
**Curso:** Técnico em Desenvolvimento de Sistemas — SENAI/SESI Itapeva, 2026  
**Unidades curriculares:** Projetos de Software I, Programação Back-end e Banco de Dados  
**Professores:** João Paulo Lepinsk de Macedo e Rafael Ribas de Lima

[Perfil no GitHub](https://github.com/JoaoLucas-22)
