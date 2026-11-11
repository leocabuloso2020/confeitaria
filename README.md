# 🎂 Senhor Bolo — Sistema Completo de Gestão de Confeitaria

> **Ecossistema full-stack desenvolvido pela equipe CDPDevTeam**  
> Backend API · E-Commerce Web · Desktop ERP/PDV · App Mobile · PostgreSQL

---

## 📐 Arquitetura do Sistema

```
SenhorBolo/
├── 🗄️  database/     → Scripts SQL PostgreSQL (17 tabelas, 37 procedures)
├── 🔗 api/          → Backend REST em PHP (JWT, PDO, Slim/custom router)
├── 🌐 web/          → E-commerce PHP + HTML5/CSS3/SASS
├── 🖥️  desktop/      → ERP/PDV Windows Forms C# .NET 4.7.2 (Npgsql + Guna.UI2)
├── 📱 mobile/       → App Flutter/Dart (Android + iOS)
├── 📚 docs/         → Documentação da equipe CDPDevTeam
├── 🐳 docker-compose.yml  → PostgreSQL 14 local
├── ⚙️  .env               → Variáveis de ambiente (configurar antes de rodar)
└── 🚀 start_all.bat       → Script de inicialização de todos os serviços
```

---

## ⚡ Início Rápido

### Pré-requisitos

| Ferramenta | Versão | Download |
|---|---|---|
| Docker Desktop | ≥ 4.x | [docker.com](https://www.docker.com/products/docker-desktop/) |
| PHP | ≥ 8.0 | [windows.php.net](https://windows.php.net/download/) |
| Composer | ≥ 2.x | [getcomposer.org](https://getcomposer.org/) |
| Visual Studio | 2019/2022 | [visualstudio.com](https://visualstudio.microsoft.com/) |
| Flutter SDK | ≥ 3.x | [flutter.dev](https://flutter.dev/docs/get-started/install/windows) |
| PostgreSQL (opcional) | 14 | Via Docker (ver abaixo) |

### 1️⃣ Configurar variáveis de ambiente

Edite o arquivo `.env` na raiz (já criado com valores padrão para dev local):

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=senhor_bolo
DB_USER=senhor_bolo_user
DB_PASS=senha_segura_123
```

### 2️⃣ Subir o banco de dados (Docker)

```bash
docker compose up -d
# Aguarde ~15 segundos para o PostgreSQL inicializar e rodar o SQL de setup
```

O arquivo `database/senhor_bolo_database.sql` é executado automaticamente  
e cria todas as 17 tabelas, 37 stored procedures e dados de catálogo.

### 3️⃣ Iniciar todos os serviços

```bat
start_all.bat
```

Ou manualmente:

---

## 🔗 Backend API REST (PHP)

```bash
cd api
composer install
php -S localhost:8000 -t public_html
```

**Endpoints principais:**

| Método | Rota | Descrição |
|---|---|---|
| GET | `/api/bolo` | Lista todos os bolos do catálogo |
| GET | `/api/massa` | Lista tipos de massa |
| GET | `/api/recheio` | Lista recheios |
| GET | `/api/cobertura` | Lista coberturas |
| GET | `/api/confeito` | Lista confeitos |
| POST | `/api/login` | Autenticação JWT (cliente) |
| GET | `/api/pedido` | Lista pedidos (autenticado) |
| POST | `/api/pedido` | Cria novo pedido |

**Teste rápido:**
```
http://localhost:8000/api/bolo
```

---

## 🌐 Frontend Web E-Commerce (PHP)

```bash
cd web/Site
php -S localhost:8080
```

**Acesse:** http://localhost:8080

Funcionalidades:
- Catálogo de bolos com personalização em tempo real
- Carrinho de compras com aplicação de cupons
- Rastreamento de pedidos
- Área do cliente (login, perfil, histórico)

---

## 🖥️ Desktop ERP/PDV (C# .NET Windows Forms)

**Requisitos:** Visual Studio 2019/2022 com .NET Framework 4.7.2 Developer Pack

```
Abra: desktop/SrBolo_Prototype1/SrBolo_Prototype1.sln
Restaure pacotes NuGet (Guna.UI2, Npgsql)
Pressione F5 para compilar e executar
```

**Ou via linha de comando (após instalar o .NET 4.7.2 targeting pack):**
```bat
"C:\Program Files (x86)\Microsoft Visual Studio\2019\BuildTools\MSBuild\Current\Bin\MSBuild.exe" ^
  desktop\SrBolo_Prototype1\SrBolo_Prototype1.sln /t:Build /p:Configuration=Debug
```

**Configuração do banco (App.config):**  
O arquivo `desktop/SrBolo_Prototype1/SrBolo_Prototype1/App.config` já está atualizado  
com a ConnectionString para banco local. Ajuste se necessário.

**Módulos do sistema:**
- 🏪 **Balcão/Caixa (PDV)** — Vendas presenciais
- 👨‍🍳 **Confeiteiro** — Fila de produção com detalhes de montagem
- 📊 **Financeiro** — Gráficos de faturamento e ticket médio
- 👔 **Gerencial** — Cadastro de funcionários, insumos e produtos

---

## 📱 App Mobile (Flutter/Dart)

```bash
cd mobile/senhor_bolo
flutter pub get
flutter run
```

> **Nota:** Certifique-se de que a API está rodando antes de iniciar o app.  
> A URL da API está configurada em `lib/constants.dart`.

**Para emulador Android:** a URL padrão `http://10.0.2.2:8000/...` já aponta para o `localhost` do PC host.  
**Para dispositivo físico:** altere o IP em `constants.dart` para o IP local da sua máquina.

---

## 🗄️ Banco de Dados PostgreSQL

### Estrutura (17 tabelas)

| Tabela | Descrição |
|---|---|
| `cliente` | Dados dos clientes (e-mail, nome, CPF, senha) |
| `funcionario` | Dados dos funcionários e cargos |
| `cargo` | Cargos e salários |
| `produto` | Catálogo de bolos e produtos |
| `massa_bolo` | Tipos de massa disponíveis |
| `recheio_bolo` | Tipos de recheio |
| `cobertura_bolo` | Tipos de cobertura |
| `confeito_bolo` | Tipos de confeito/decoração |
| `categoria_produto` | Categorias de produto com preço/custo |
| `pedido` | Pedidos (online e presencial) |
| `item_pedido` | Itens de cada pedido |
| `cupons` | Cupons de desconto |
| `cupom_cliente` | Associação cupom × cliente |
| `endereco` | Endereços de entrega |
| `endereco_cliente` | Associação endereço × cliente |
| `telefone_cliente` | Telefones dos clientes |
| `funcionario_cargo` | Associação funcionário × cargo |

### Stored Procedures (37 no total)

Incluem: fechamento de caixa, cálculo de ticket médio, pedidos em trânsito,  
produtos mais vendidos, autenticação de clientes e funcionários, entre outras.

### Restaurar banco manualmente (sem Docker)

```sql
-- Conecte-se ao PostgreSQL e execute:
CREATE DATABASE senhor_bolo;
CREATE USER senhor_bolo_user WITH PASSWORD 'senha_segura_123';
GRANT ALL PRIVILEGES ON DATABASE senhor_bolo TO senhor_bolo_user;
-- Depois importe:
-- psql -U senhor_bolo_user -d senhor_bolo -f database/senhor_bolo_database.sql
```

---

## 🔄 Histórico de Migrações de Conexão

> **Heroku desativado** — As conexões hardcoded com `ec2-34-203-114-67.compute-1.amazonaws.com`  
> foram removidas de todos os módulos e substituídas por variáveis de ambiente.

| Arquivo | Antes | Depois |
|---|---|---|
| `api/App/Common/databaseConnector.php` | Credenciais Heroku hardcoded | Leitura de `$_ENV` com fallback local |
| `web/Site/class/Sql.php` | PDO Heroku hardcoded | Lê `.env` + fallback local |
| `desktop/.../DAO/ClassConexao.cs` | Strings Heroku estáticas | `ConfigurationManager` + env vars |
| `desktop/.../App.config` | Sem ConnectionStrings | `SenhorBoloDb` apontando para localhost |
| `mobile/.../lib/constants.dart` | URL Heroku hardcoded | `localhost` / emulador Android |

---

## 🛠️ Ferramentas Opcionais

### pgAdmin (interface gráfica para o banco)

```bash
docker compose --profile admin up -d
# Acesse: http://localhost:5050
# Email: admin@senhorbolo.com / Senha: admin123
```

---

## 👥 Equipe

**CDPDevTeam** — Sistema desenvolvido como projeto acadêmico completo.

- API REST PHP: `github.com/CDPDevTeam/SenhorBolo-API`
- Web PHP: `github.com/CDPDevTeam/SenhorBolo-Web`
- Desktop C#: `github.com/CDPDevTeam/SenhorBolo-Desktop`
- Mobile Flutter: `github.com/CDPDevTeam/SenhorBolo-Mobile`
- Banco de Dados: `github.com/CDPDevTeam/SenhorBolo-BD`
- Docs: `github.com/CDPDevTeam/.github`

---

*Restaurado e integrado por Antigravity (CDPDevTeam) — Nov/2026*
