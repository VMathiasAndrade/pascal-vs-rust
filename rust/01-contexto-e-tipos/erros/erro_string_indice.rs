// Arquivo INTENCIONALMENTE INVALIDO para demonstrar proibicao de indexacao direta
// em String UTF-8 por inteiro (E0277). A falha de compilacao e o resultado esperado.

fn main() {
    let s = String::from("Olá");
    let c = s[0]; // ERRO E0277: 'String'/'str' nao implementa Index<{integer}> por causa do UTF-8
    println!("{:?}", c);
}
