// Demonstracao pratica de escopo lexico, blocos e shadowing em Rust (Edicao 2024)

const X_GLOBAL: i32 = 10;

fn mostrar_global() {
    println!("Em mostrar_global, X_GLOBAL = {}", X_GLOBAL);
}

fn externa(param: i32) {
    let x = 20; // Shadowing de X_GLOBAL apenas no contexto local; nao altera X_GLOBAL
    println!("Em externa (antes do bloco): x = {}, param = {}", x, param);

    {
        // Novo escopo lexico de bloco: pode criar nova ligacao com o mesmo nome 'x'
        let x = x + 10;
        let y = 42;
        println!("No bloco interno: x (shadowed) = {}, y = {}", x, y);
    } // 'y' e o 'x' interno saem de escopo aqui

    println!("Em externa (apos o bloco): x = {}", x);

    // Shadowing tambem permite mudar o tipo mantendo a clareza do nome
    let entrada = "1234";
    let entrada: usize = entrada.len();
    println!("Shadowing com mudanca de tipo (tamanho de \"1234\"): {}", entrada);

    mostrar_global();
}

fn main() {
    println!("Em main (antes): X_GLOBAL = {}", X_GLOBAL);
    externa(5);
    println!("Em main (depois): X_GLOBAL = {}", X_GLOBAL);
}
