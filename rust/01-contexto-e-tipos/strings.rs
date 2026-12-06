// Strings em Rust (Edicao 2024): &str (slice UTF-8 imutavel) e String (heap UTF-8 mutavel)

fn main() {
    // 1. &str: referencia imutavel para sequencia valida de bytes UTF-8
    let literal: &str = "Olá";
    println!(
        "&str \"{}\": {} bytes (UTF-8), {} escalares Unicode",
        literal,
        literal.len(),
        literal.chars().count()
    );

    // 2. String: proprietaria no heap, redimensionavel, mutavel apenas com 'mut'
    let mut frase = String::from("Rust");
    frase.push_str(" 2024 🦀");
    println!(
        "String \"{}\": {} bytes, {} escalares Unicode, capacidade={} bytes",
        frase,
        frase.len(),
        frase.chars().count(),
        frase.capacity()
    );

    // Fatiamento por fronteira de byte valida (slice) e iteracao segura por chars
    let prefixo: &str = &frase[0..4];
    println!("Prefixo (bytes 0..4): \"{}\"", prefixo);
    print!("Chars individuais: ");
    for ch in literal.chars() {
        print!("'{}' ", ch);
    }
    println!();
}
