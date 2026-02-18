# MixArt Mobile

App Flutter que consome a API MixArt.

## Rodar o app

```bash
cd src/mobile
flutter run
```

## Configurar URL da API

A URL da API é definida no arquivo `.env` na raiz do projeto mobile:

```
BASE_URL=http://SEU_IP:5001
```

1. Copie o template: `cp .env.example .env`
2. Obtenha o IP da sua máquina: `ifconfig | grep "inet "` (macOS/Linux)
3. Edite `.env` e substitua `SEU_IP` pelo IP obtido (ex: `http://192.168.10.106:5001`)

**Quando rodar com backend no Docker**, use o IP da máquina onde o Docker está rodando para que o celular/emulador acesse a API.

## Usuários de teste

| Email | Senha | Perfil |
|-------|-------|--------|
| artista@mixart.com | 123456 | Artista |
| contratante@mixart.com | 123456 | Contratante |

## Estrutura

- **core/** – API client, erros, constantes
- **features/auth** – Login, storage JWT
- **features/artists** – Listagem e perfil de artistas
- **features/contracts** – Criar proposta (contratante), aceitar/recusar (artista)
- **features/wallet** – Saldo e transações (artista)

## Fluxo

1. **Login** → Artista ou Contratante
2. **Contratante:** Lista artistas → Perfil → Contratar → Preencher proposta
3. **Artista:** Propostas recebidas → Detalhe → Aceitar/Recusar | Carteira
