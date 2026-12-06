// Tipos primitivos, tamanhos fixos e representacao em Rust (Edicao 2024)
use std::mem::size_of;

fn main() {
    let i: i32 = -42;
    let u: u64 = 1_000_000;
    let r: f64 = 3.14159;
    let b: bool = true;
    let c_ascii: char = 'A';
    let c_unicode: char = '🦀'; // Unicode Scalar Value (U+1F980)

    println!("--- Valores e tipos primitivos ---");
    println!("i32: {} | u64: {} | bool: {} | f64: {:.5}", i, u, b, r);
    println!("char ASCII: '{}' (U+{:04X}) | char Unicode: '{}' (U+{:04X})",
             c_ascii, c_ascii as u32, c_unicode, c_unicode as u32);

    println!("--- Representacao definida pela especificacao Rust ---");
    println!("size_of::<i32>()  = {} bytes (faixa {} ..= {})", size_of::<i32>(), i32::MIN, i32::MAX);
    println!("size_of::<i64>()  = {} bytes (faixa {} ..= {})", size_of::<i64>(), i64::MIN, i64::MAX);
    println!("size_of::<f64>()  = {} bytes (IEEE 754 binary64)", size_of::<f64>());
    println!("size_of::<bool>() = {} byte (0x00=false, 0x01=true; false as u8={}, true as u8={})",
             size_of::<bool>(), false as u8, true as u8);
    println!("size_of::<char>() = {} bytes (sempre USV: 0x0000..=0xD7FF ou 0xE000..=0x10FFFF)",
             size_of::<char>());
}
