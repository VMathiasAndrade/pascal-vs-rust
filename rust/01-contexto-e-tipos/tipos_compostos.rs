// Demonstra tipos compostos em Rust (Edicao 2024): array, slice, tupla, struct, enum e HashSet
use std::collections::HashSet;

enum Forma {
    Circulo(f64),
    Retangulo { largura: f64, altura: f64 },
}

fn calcular_area(f: &Forma) -> f64 {
    match f {
        Forma::Circulo(r) => 3.14159 * r * r,
        Forma::Retangulo { largura, altura } => largura * altura,
    }
}

fn somar_slice(valores: &[i32]) -> i32 {
    let mut soma = 0;
    for v in valores {
        soma += v;
    }
    soma
}

#[derive(Eq, Hash, PartialEq)]
enum Dia {
    Seg,
    Ter,
    Qua,
    Qui,
    Sex,
    Sab,
}

fn main() {
    // 1. Array de tamanho fixo [T; N] (sempre indexado de 0..N-1) e slice &[T]
    let notas: [i32; 4] = [8, 9, 7, 10];
    let soma = somar_slice(&notas);
    println!("Array [i32; 4] soma = {} | media = {:.2}", soma, soma as f64 / 4.0);

    // 2. Tupla heterogenea (produto cartesiano posicional)
    let registro_rapido: (&str, i32, bool) = ("LP", 2026, true);
    println!("Tupla: ({}, {}, {})", registro_rapido.0, registro_rapido.1, registro_rapido.2);

    // 3. Enum (uniao discriminada segura com verificacao de exaustividade)
    let f1 = Forma::Circulo(2.0);
    let f2 = Forma::Retangulo { largura: 3.0, altura: 4.0 };
    println!("Area circulo = {:.2} | Area retangulo = {:.2}", calcular_area(&f1), calcular_area(&f2));

    // 4. Conjunto via biblioteca padrao (nao ha tipo 'set of' nativo na sintaxe central)
    let uteis = HashSet::from([Dia::Seg, Dia::Ter, Dia::Qua, Dia::Qui, Dia::Sex]);
    let plantao = HashSet::from([Dia::Sex, Dia::Sab]);
    println!("Sex eh dia util? {}", uteis.contains(&Dia::Sex));
    println!("Sab na intersecao? {}", uteis.contains(&Dia::Sab) && plantao.contains(&Dia::Sab));
    println!("Sex na intersecao? {}", uteis.contains(&Dia::Sex) && plantao.contains(&Dia::Sex));
}
