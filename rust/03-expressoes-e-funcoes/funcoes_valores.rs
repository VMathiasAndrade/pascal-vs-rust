fn dobro(a: i32) -> i32 {
    a * 2
}

fn executar<F>(operacao: F, a: i32) -> i32
where
    F: Fn(i32) -> i32,
{
    operacao(a)
}

fn main() {
    println!("resultado={}", executar(dobro, 7));

    let fator = 3;
    let triplo = |a| a * fator;
    println!("closure={}", executar(triplo, 7));

    let pode_ler = true;
    let condicional = || if pode_ler { 1 } else { 0 };
    println!("closure condicional={}", condicional());
}
