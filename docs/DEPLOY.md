# Publicar o EsToDoList

[Voltar ao README](../README.md)

## Endereços

- Site: https://estodolist-gamma.vercel.app
- Repositório: https://github.com/JoaoLucas-22/Estodolist

## Supabase

1. Crie o projeto e guarde a senha do banco.
2. Execute [supabase.sql](../supabase.sql) no SQL Editor.
3. Confira se a tabela `tarefa` aparece no Table Editor.
4. Em **Connect**, copie a conexão do **Transaction pooler**, porta **6543**.
5. Substitua o marcador da senha e mantenha `sslmode=require` na URL.

Copie o servidor e o usuário do painel; não monte esses campos por conta própria. Se a senha tiver caracteres reservados de URL, codifique-os antes de inseri-la na conexão.

## Vercel

Importe `JoaoLucas-22/Estodolist` na Vercel e selecione a raiz do repositório. O projeto exporta a instância Flask `app` em `app.py`; as dependências estão em `requirements.txt` e os arquivos estáticos em `public/`.

Cadastre as variáveis no ambiente **Production**:

| Variável | Valor |
| --- | --- |
| `SECRET_KEY` | Uma chave aleatória para produção |
| `ADMIN_EMAIL` | E-mail de login |
| `ADMIN_SENHA` | Senha do login |
| `DATABASE_URL` | Conexão do Transaction pooler com SSL |
| `SESSION_COOKIE_SECURE` | `1` |

Após alterar variáveis, faça um novo deploy. Em desenvolvimento local por HTTP, deixe `SESSION_COOKIE_SECURE` ausente ou com valor `0`.

Referências: [Flask na Vercel](https://vercel.com/docs/frameworks/backend/flask) e [conexões PostgreSQL no Supabase](https://supabase.com/docs/guides/database/connecting-to-postgres).

## Conferência depois do deploy

- Abrir a URL e conferir o redirecionamento para login.
- Entrar com o login configurado.
- Cadastrar uma tarefa e conferir seu registro no Supabase.
- Editar, concluir, reabrir e excluir uma tarefa de teste.
- Sair e confirmar que a lista volta a exigir login.
- Conferir a interface no celular.
- Entregar o link do site e o link do repositório ao professor.

## Erros comuns

| Mensagem ou sintoma | Conferir |
| --- | --- |
| `KeyError: SECRET_KEY` | Variável ausente ou `.env` fora da pasta do projeto |
| `No module named dotenv` ou `psycopg` | Instalação de `requirements.txt` no Python usado para executar |
| `password authentication failed` | Senha do banco e usuário da conexão |
| `relation "tarefa" does not exist` | Executar o SQL no mesmo projeto apontado por `DATABASE_URL` |
| `failed to resolve host` | Nome do servidor copiado do painel |
| Timeout | Rede, disponibilidade do projeto e acesso ao pooler |
| Erro 500 na Vercel | Logs de execução e variáveis do ambiente |
| Página sem estilo | `public/style.css`, caminho `/style.css` e acesso à CDN |

## Segredos

O `.env` não faz parte do repositório nem do pacote enviado à Vercel. Use o painel para cadastrar os valores. Se uma senha for exposta, altere-a no serviço correspondente e atualize os ambientes que a utilizam.
