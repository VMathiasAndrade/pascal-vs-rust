// Exemplo equivalente em Rust (Edicao 2024)
// Demonstra tipos primitivos, struct, constante, inferencia, imutabilidade e funcao

const TAXA_DESCONTO: f64 = 0.10;
const QTD_MIN_DESCONTO: u32 = 5;

struct Produto {
    codigo: i32,
    nome: &'static str,
    categoria: char,
    preco_unitario: f64,
    quantidade: u32,
    em_estoque: bool,
}

fn calcular_total(p: &Produto) -> f64 {
    if !p.em_estoque {
        0.0
    } else {
        let bruto = p.preco_unitario * f64::from(p.quantidade);
        if p.quantidade >= QTD_MIN_DESCONTO {
            bruto * (1.0 - TAXA_DESCONTO)
        } else {
            bruto
        }
    }
}

fn main() {
    let item = Produto {
        codigo: 101,
        nome: "Teclado Mec.",
        categoria: 'P',
        preco_unitario: 250.00,
        quantidade: 6,
        em_estoque: true,
    };

    // Tipo inferido automaticamente como f64 a partir do retorno de calcular_total
    let total_final = calcular_total(&item);

    println!("Produto: {} (Codigo {})", item.nome, item.codigo);
    println!("Categoria: {} | Em estoque: {}", item.categoria, item.em_estoque);
    println!("Preco unitario: {:.2} | Qtd: {}", item.preco_unitario, item.quantidade);
    println!("Total final: {:.2}", total_final);
}
