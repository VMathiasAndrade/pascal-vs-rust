
fn main() {
    let texto = "abc";

    let resultado = texto.parse::<i32>();

    match resultado {
        Ok(numero) => println!("Conversao realizada: {}", numero),
        Err(_) => println!("Erro: texto invalido para conversao!"),
    }
}
