// Arquivo INTENCIONALMENTE INVALIDO para demonstrar imutabilidade padrao em Rust (E0384).
// A falha de compilacao e o resultado esperado.

fn main() {
    let x = 10;
    x = 20; // ERRO E0384: variavel declarada com 'let' (sem 'mut') nao pode ser reatribuida
    println!("{}", x);
}
