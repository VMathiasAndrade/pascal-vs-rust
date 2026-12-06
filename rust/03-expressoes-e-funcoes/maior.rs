fn maior(a: i32, b: i32) -> i32 {
    if a >= b { a } else { b }
}

fn main() {
    let a = 14;
    let b = 9;
    let resultado = maior(a, b);

    println!("maior={resultado}");
    println!("aritmetica={}", (a + b) * 2);
    println!("divisao inteira={}", a / b);
    println!("resto={}", a % b);
    println!("relacional={}", a > b);
    println!("logica={}", (a > b) && (b > 0));

    let mut soma = 0;
    for i in 1..=3 {
        soma += i;
    }
    println!("soma for={soma}");

    let limite = if resultado > 10 { "alto" } else { "baixo" };
    println!("if como expressao={limite}");
}
