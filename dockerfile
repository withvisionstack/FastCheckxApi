# ============================
# Stage 1 — Build
# ============================
FROM rust:1.75-slim AS builder

RUN apt-get update && apt-get install -y \
    pkg-config \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Cache de dependências
COPY Cargo.toml Cargo.lock ./
RUN mkdir src && echo "fn main() {}" > src/main.rs \
    && cargo build --release \
    && rm -rf src

# Copiar código real
COPY src ./src

# Build final
RUN cargo build --release


# ============================
# Stage 2 — Runtime
# ============================
FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    ca-certificates \
    libssl3 \
    && rm -rf /var/lib/apt/lists/*

# Criar usuário seguro
RUN useradd -m -u 1001 appuser

WORKDIR /app

# Copiar binário do builder
COPY --from=builder /app/target/release/minha_api /app/api

RUN chown -R appuser:appuser /app
USER appuser

EXPOSE 3000

ENV RUST_LOG=info
ENV HOST=0.0.0.0
ENV PORT=3000

CMD ["/app/api"]