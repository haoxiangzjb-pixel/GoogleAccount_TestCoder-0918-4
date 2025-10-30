// Exemplo de como usar `match` em Rust para lidar com diferentes valores de enum

#[derive(Debug)]
enum Status {
    Pending,
    Processing,
    Completed(String), // Contém uma string com informação adicional
    Failed { reason: String, code: u32 }, // Contém dados estruturados
    Canceled,
}

// Função que demonstra o uso de match com diferentes variantes de enum
fn handle_status(status: Status) {
    match status {
        Status::Pending => {
            println!("Status: Aguardando processamento...");
        },
        Status::Processing => {
            println!("Status: Em processamento...");
        },
        Status::Completed(message) => {
            println!("Status: Concluído com mensagem: {}", message);
        },
        Status::Failed { reason, code } => {
            println!("Status: Falhou com razão: '{}', código: {}", reason, code);
        },
        Status::Canceled => {
            println!("Status: Cancelado");
        },
    }
}

// Função para demonstrar como usar match para retornar valores
fn get_status_message(status: Status) -> String {
    match status {
        Status::Pending => "Aguardando".to_string(),
        Status::Processing => "Processando".to_string(),
        Status::Completed(msg) => format!("Concluído: {}", msg),
        Status::Failed { reason, .. } => format!("Falhou: {}", reason), // Usando .. para ignorar o campo code
        Status::Canceled => "Cancelado".to_string(),
    }
}

fn main() {
    // Exemplos de uso do enum com diferentes variantes
    let statuses = vec![
        Status::Pending,
        Status::Processing,
        Status::Completed("Tarefa finalizada com sucesso!".to_string()),
        Status::Failed { reason: "Erro de conexão".to_string(), code: 500 },
        Status::Canceled,
    ];

    println!("Demonstração do uso de match com enum:");
    for status in statuses {
        handle_status(status);
    }

    println!("\nDemonstração de match retornando valores:");
    let status = Status::Completed("Operação bem-sucedida".to_string());
    let message = get_status_message(status);
    println!("{}", message);

    // Exemplo de como usar match com Option<T>
    let maybe_number: Option<i32> = Some(42);
    match maybe_number {
        Some(value) => println!("Número encontrado: {}", value),
        None => println!("Nenhum número encontrado"),
    }

    // Exemplo de como usar match com Result<T, E>
    let result: Result<i32, &str> = Ok(100);
    match result {
        Ok(value) => println!("Valor do Result: {}", value),
        Err(error) => println!("Erro do Result: {}", error),
    }
}