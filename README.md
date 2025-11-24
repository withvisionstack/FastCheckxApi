# 📧 API Mensageiro de Email

Uma API REST moderna desenvolvida em Rust para envio e gerenciamento de emails, com documentação automática via Swagger.

## 🚀 Tecnologias

- **Rust** - Linguagem de programação
- **Axum** - Framework web assíncrono
- **Tokio** - Runtime assíncrono
- **utoipa** - Geração automática de documentação OpenAPI
- **Swagger UI** - Interface interativa da API
- **Serde** - Serialização/deserialização de dados

## 📋 Pré-requisitos

- Rust 1.70+ instalado ([rustup.rs](https://rustup.rs/))
- Cargo (vem com Rust)

## 🔧 Instalação

### Opção 1: Docker (Recomendado) 🐳

1. Clone o repositório:
```bash
git clone https://github.com/withvisionstack/api-mensageiro-email.git
cd api-mensageiro-email
```

2. Suba os containers:
```bash
docker-compose up -d
```

3. Pronto! A API estará rodando em `http://localhost:3000`

**Comandos úteis com Make:**
```bash
make help          # Ver todos os comandos
make start         # Iniciar containers
make stop          # Parar containers
make logs          # Ver logs
make rebuild       # Rebuild completo
```

### Opção 2: Local com Rust

1. Clone o repositório:
```bash
git clone https://github.com/seu-usuario/api-mensageiro-email.git
cd api-mensageiro-email
```

2. Instale as dependências e execute:
```bash
cargo build
cargo run
```

A API estará rodando em `http://127.0.0.1:3000`

## 📚 Documentação

Acesse a documentação interativa Swagger em: `http://127.0.0.1:3000/docs`

## 🛣️ Endpoints

### GET /
Retorna mensagem de boas-vindas da API

**Resposta:**
```json
{
  "texto": "Olá, API em Rust!"
}
```

## 🏗️ Estrutura do Projeto

```
api-mensageiro-email/
├── src/
│   └── main.rs              # Arquivo principal da aplicação
├── Cargo.toml               # Dependências do projeto
├── Cargo.lock               # Lock de versões
├── Dockerfile               # Imagem Docker multi-stage
├── docker-compose.yml       # Orquestração de containers
├── .dockerignore            # Arquivos ignorados no build Docker
├── Makefile                 # Atalhos para comandos comuns
├── README.md                # Este arquivo
├── CHANGELOG.md             # Histórico de versões
└── .gitignore               # Arquivos ignorados pelo Git
```

## 🐳 Docker

O projeto inclui configuração completa de Docker:

- **Multi-stage build** para imagens leves (~50MB)
- **docker-compose.yml** pronto para desenvolvimento
- **Makefile** com comandos simplificados
- Preparado para adicionar PostgreSQL e Redis

## 📝 Roadmap

- [x] Estrutura básica da API
- [x] Documentação Swagger
- [x] Dockerfile e Docker Compose
- [x] Makefile com comandos úteis
- [ ] Endpoint de envio de email
- [ ] Autenticação JWT
- [ ] Templates de email
- [ ] Fila de envio assíncrona
- [ ] PostgreSQL para armazenamento
- [ ] Redis para cache e filas
- [ ] Logs e monitoramento
- [ ] Testes unitários e integração
- [ ] CI/CD com GitHub Actions

## 🤝 Contribuindo

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/NovaFuncionalidade`)
3. Commit suas mudanças (`git commit -m 'Adiciona nova funcionalidade'`)
4. Push para a branch (`git push origin feature/NovaFuncionalidade`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## ✨ Autor

Hugo Felipe dos Santos - [@withvisionstack](https://github.com/withvisionstack)

## 🙏 Agradecimentos

- Comunidade Rust
- Documentação do Axum
- Projeto utoipa