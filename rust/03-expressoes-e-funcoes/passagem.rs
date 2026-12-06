fn somar_por_valor(mut a: i32) {
    a += 10;
    println!("dentro do valor: {a}");
}

fn somar_por_referencia(a: &mut i32) {
    *a += 10;
    println!("dentro da referencia: {a}");
}

fn main() {
    let mut numero = 5;

    somar_por_valor(numero);
    println!("apos valor: {numero}");

    somar_por_referencia(&mut numero);
    println!("apos referencia: {numero}");
}
