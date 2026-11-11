# ðŸŽ‚ Senhor Bolo â€” Sistema Completo de GestÃ£o de Confeitaria

> **Ecossistema full-stack desenvolvido pela equipe CDPDevTeam**  
> Backend API Â· E-Commerce Web Â· Desktop ERP/PDV Â· App Mobile Â· PostgreSQL

---

## ðŸ“ Arquitetura do Sistema

```
SenhorBolo/
â”œâ”€â”€ ðŸ—„ï¸  database/     â†’ Scripts SQL PostgreSQL (17 tabelas, 37 procedures)
â”œâ”€â”€ ðŸ”— api/          â†’ Backend REST em PHP (JWT, PDO, Slim/custom router)
â”œâ”€â”€ ðŸŒ web/          â†’ E-commerce PHP + HTML5/CSS3/SASS
â”œâ”€â”€ ðŸ–¥ï¸  desktop/      â†’ ERP/PDV Windows Forms C# .NET 4.7.2 (Npgsql + Guna.UI2)
â”œâ”€â”€ ðŸ“± mobile/       â†’ App Flutter/Dart (Android + iOS)
â”œâ”€â”€ ðŸ“š docs/         â†’ DocumentaÃ§Ã£o da equipe CDPDevTeam
â”œâ”€â”€ ðŸ³ docker-compose.yml  â†’ PostgreSQL 14 local
â”œâ”€â”€ âš™ï¸  .env               â†’ VariÃ¡veis de ambiente (configurar antes de rodar)
â””â”€â”€ ðŸš€ start_all.bat       â†’ Script de inicializaÃ§Ã£o de todos os serviÃ§os
```

---

## âš¡ InÃ­cio RÃ¡pido

### PrÃ©-requisitos

| Ferramenta | VersÃ£o | Download |
|---|---|---|
| Docker Desktop | â‰¥ 4.x | [docker.com](https://www.docker.com/products/docker-desktop/) |
| PHP | â‰¥ 8.0 | [windows.php.net](https://windows.php.net/download/) |
| Composer | â‰¥ 2.x | [getcomposer.org](https://getcomposer.org/) |
| Visual Studio | 2019/2022 | [visualstudio.com](https://visualstudio.microsoft.com/) |
| Flutter SDK | â‰¥ 3.x | [flutter.dev](https://flutter.dev/docs/get-started/install/windows) |
| PostgreSQL (opcional) | 14 | Via Docker (ver abaixo) |

### 1ï¸âƒ£ Configurar variÃ¡veis de ambiente

Edite o arquivo `.env` na raiz (jÃ¡ criado com valores padrÃ£o para dev local):

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=senhor_bolo
DB_USER=senhor_bolo_user
DB_PASS=senha_segura_123
```

### 2ï¸âƒ£ Subir o banco de dados (Docker)

```bash
docker compose up -d
# Aguarde ~15 segundos para o PostgreSQL inicializar e rodar o SQL de setup
```

O arquivo `database/senhor_bolo_database.sql` Ã© executado automaticamente  
e cria todas as 17 tabelas, 37 stored procedures e dados de catÃ¡logo.

### 3ï¸âƒ£ Iniciar todos os serviÃ§os

```bat
start_all.bat
```

Ou manualmente:

---

## ðŸ”— Backend API REST (PHP)

```bash
cd api
composer install
php -S localhost:8000 -t public_html
```

**Endpoints principais:**

| MÃ©todo | Rota | DescriÃ§Ã£o |
|---|---|---|
| GET | `/api/bolo` | Lista todos os bolos do catÃ¡logo |
| GET | `/api/massa` | Lista tipos de massa |
| GET | `/api/recheio` | Lista recheios |
| GET | `/api/cobertura` | Lista coberturas |
| GET | `/api/confeito` | Lista confeitos |
| POST | `/api/login` | AutenticaÃ§Ã£o JWT (cliente) |
| GET | `/api/pedido` | Lista pedidos (autenticado) |
| POST | `/api/pedido` | Cria novo pedido |

**Teste rÃ¡pido:**
```
http://localhost:8000/api/bolo
```

---

## ðŸŒ Frontend Web E-Commerce (PHP)

```bash
cd web/Site
php -S localhost:8080
```

**Acesse:** http://localhost:8080

Funcionalidades:
- CatÃ¡logo de bolos com personalizaÃ§Ã£o em tempo real
- Carrinho de compras com aplicaÃ§Ã£o de cupons
- Rastreamento de pedidos
- Ãrea do cliente (login, perfil, histÃ³rico)

---

## ðŸ–¥ï¸ Desktop ERP/PDV (C# .NET Windows Forms)

**Requisitos:** Visual Studio 2019/2022 com .NET Framework 4.7.2 Developer Pack

```
Abra: desktop/SrBolo_Prototype1/SrBolo_Prototype1.sln
Restaure pacotes NuGet (Guna.UI2, Npgsql)
Pressione F5 para compilar e executar
```

**Ou via linha de comando (apÃ³s instalar o .NET 4.7.2 targeting pack):**
```bat
"C:\Program Files (x86)\Microsoft Visual Studio\2019\BuildTools\MSBuild\Current\Bin\MSBuild.exe" ^
  desktop\SrBolo_Prototype1\SrBolo_Prototype1.sln /t:Build /p:Configuration=Debug
```

**ConfiguraÃ§Ã£o do banco (App.config):**  
O arquivo `desktop/SrBolo_Prototype1/SrBolo_Prototype1/App.config` jÃ¡ estÃ¡ atualizado  
com a ConnectionString para banco local. Ajuste se necessÃ¡rio.

**MÃ³dulos do sistema:**
- ðŸª **BalcÃ£o/Caixa (PDV)** â€” Vendas presenciais
- ðŸ‘¨â€ðŸ³ **Confeiteiro** â€” Fila de produÃ§Ã£o com detalhes de montagem
- ðŸ“Š **Financeiro** â€” GrÃ¡ficos de faturamento e ticket mÃ©dio
- ðŸ‘” **Gerencial** â€” Cadastro de funcionÃ¡rios, insumos e produtos

---

## ðŸ“± App Mobile (Flutter/Dart)

```bash
cd mobile/senhor_bolo
flutter pub get
flutter run
```

> **Nota:** Certifique-se de que a API estÃ¡ rodando antes de iniciar o app.  
> A URL da API estÃ¡ configurada em `lib/constants.dart`.

**Para emulador Android:** a URL padrÃ£o `http://10.0.2.2:8000/...` jÃ¡ aponta para o `localhost` do PC host.  
**Para dispositivo fÃ­sico:** altere o IP em `constants.dart` para o IP local da sua mÃ¡quina.

---

## ðŸ—„ï¸ Banco de Dados PostgreSQL

### Estrutura (17 tabelas)

| Tabela | DescriÃ§Ã£o |
|---|---|
| `cliente` | Dados dos clientes (e-mail, nome, CPF, senha) |
| `funcionario` | Dados dos funcionÃ¡rios e cargos |
| `cargo` | Cargos e salÃ¡rios |
| `produto` | CatÃ¡logo de bolos e produtos |
| `massa_bolo` | Tipos de massa disponÃ­veis |
| `recheio_bolo` | Tipos de recheio |
| `cobertura_bolo` | Tipos de cobertura |
| `confeito_bolo` | Tipos de confeito/decoraÃ§Ã£o |
| `categoria_produto` | Categorias de produto com preÃ§o/custo |
| `pedido` | Pedidos (online e presencial) |
| `item_pedido` | Itens de cada pedido |
| `cupons` | Cupons de desconto |
| `cupom_cliente` | AssociaÃ§Ã£o cupom Ã— cliente |
| `endereco` | EndereÃ§os de entrega |
| `endereco_cliente` | AssociaÃ§Ã£o endereÃ§o Ã— cliente |
| `telefone_cliente` | Telefones dos clientes |
| `funcionario_cargo` | AssociaÃ§Ã£o funcionÃ¡rio Ã— cargo |

### Stored Procedures (37 no total)

Incluem: fechamento de caixa, cÃ¡lculo de ticket mÃ©dio, pedidos em trÃ¢nsito,  
produtos mais vendidos, autenticaÃ§Ã£o de clientes e funcionÃ¡rios, entre outras.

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

## ðŸ”„ HistÃ³rico de MigraÃ§Ãµes de ConexÃ£o

> **Heroku desativado** â€” As conexÃµes hardcoded com `ec2-34-203-114-67.compute-1.amazonaws.com`  
> foram removidas de todos os mÃ³dulos e substituÃ­das por variÃ¡veis de ambiente.

| Arquivo | Antes | Depois |
|---|---|---|
| `api/App/Common/databaseConnector.php` | Credenciais Heroku hardcoded | Leitura de `$_ENV` com fallback local |
| `web/Site/class/Sql.php` | PDO Heroku hardcoded | LÃª `.env` + fallback local |
| `desktop/.../DAO/ClassConexao.cs` | Strings Heroku estÃ¡ticas | `ConfigurationManager` + env vars |
| `desktop/.../App.config` | Sem ConnectionStrings | `SenhorBoloDb` apontando para localhost |
| `mobile/.../lib/constants.dart` | URL Heroku hardcoded | `localhost` / emulador Android |

---

## ðŸ› ï¸ Ferramentas Opcionais

### pgAdmin (interface grÃ¡fica para o banco)

```bash
docker compose --profile admin up -d
# Acesse: http://localhost:5050
# Email: admin@confeitaria.com / Senha: admin123
```

---

## ðŸ‘¥ Equipe

**CDPDevTeam** â€” Sistema desenvolvido como projeto acadÃªmico completo.

- API REST PHP: `github.com/CDPDevTeam/SenhorBolo-API`
- Web PHP: `github.com/CDPDevTeam/SenhorBolo-Web`
- Desktop C#: `github.com/CDPDevTeam/SenhorBolo-Desktop`
- Mobile Flutter: `github.com/CDPDevTeam/SenhorBolo-Mobile`
- Banco de Dados: `github.com/CDPDevTeam/SenhorBolo-BD`
- Docs: `github.com/CDPDevTeam/.github`

---

*Restaurado e integrado por Antigravity â€” Nov/2026*

