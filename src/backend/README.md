# MixArt Backend

API ASP.NET Core 8.0 com Clean Architecture, Entity Framework Core e PostgreSQL (Docker).

## Pré-requisitos

- .NET 8 SDK
- Docker e Docker Compose (para rodar com PostgreSQL)

## Rodar com Docker (recomendado)

Na raiz do repositório:

```bash
docker compose up -d
```

A API estará em **http://localhost:5001** e o Swagger em **http://localhost:5001/swagger**.

### Conectar o app mobile ao backend no Docker

Quando o backend roda no Docker e o app mobile está em celular físico ou emulador, use o IP da sua máquina no mobile:

1. Obtenha o IP: `ifconfig | grep "inet "` (macOS/Linux)
2. Edite `src/mobile/.env` e defina:
   ```
   BASE_URL=http://SEU_IP:5001
   ```

Para rodar o backend localmente (fora do Docker) acessível por outros dispositivos, edite também `MixArt.API/Properties/launchSettings.json` em `applicationUrl`: `"applicationUrl": "http://SEU_IP:5001"`.

## Rodar localmente (sem Docker)

```bash
cd src/backend
dotnet restore
dotnet run --project MixArt.API
```

Ou na raiz do repositório:

```bash
dotnet run --project src/backend/MixArt.API
```

A API estará em: **http://localhost:5000**  
Swagger: **http://localhost:5000/swagger**

## Conexão com banco

Por padrão usa **SQLite** (`Data Source=mixart.db`), compatível com macOS/Linux/Windows. Para usar SQL Server no Windows:

```json
"ConnectionStrings": {
  "DefaultConnection": "Server=(localdb)\\mssqllocaldb;Database=MixArtDb;Trusted_Connection=True;TrustServerCertificate=True;"
}
```

## Usuários de teste (Seed)

| Email | Senha | Role |
|-------|-------|------|
| artista@mixart.com | 123456 | ARTIST |
| contratante@mixart.com | 123456 | CONTRACTOR |
