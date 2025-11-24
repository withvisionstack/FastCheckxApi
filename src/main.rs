use axum::{routing::get, Json, Router};
use serde::Serialize;
use utoipa::{OpenApi, ToSchema};
use utoipa_swagger_ui::SwaggerUi;

#[derive(Serialize, ToSchema)]
struct Mensagem {
    texto: String,
}

#[utoipa::path(
    get,
    path = "/",
    responses(
        (status = 200, description = "Retorna mensagem de boas-vindas", body = Mensagem)
    )
)]
async fn hello() -> Json<Mensagem> {
    Json(Mensagem {
        texto: "Olá, API em Rust!".to_string(),
    })
}

#[derive(OpenApi)]
#[openapi(paths(hello), components(schemas(Mensagem)))]
struct ApiDoc;

#[tokio::main]
async fn main() {
    let app = Router::new()
        .route("/", get(hello))
        .merge(SwaggerUi::new("/docs").url("/api-doc/openapi.json", ApiDoc::openapi()));

    println!("Rodando em http://127.0.0.1:3000");
    println!("Documentação Swagger em http://127.0.0.1:3000/docs");

    axum::serve(
        tokio::net::TcpListener::bind("127.0.0.1:3000")
            .await
            .unwrap(),
        app,
    )
    .await
    .unwrap();
}
