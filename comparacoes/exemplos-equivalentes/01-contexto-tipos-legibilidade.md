# Exemplo equivalente — Tipos primitivos, registro/struct, função e legibilidade (Pascal × Rust)

**Tópicos relacionados:** 4 (propriedades desejáveis), 5 (identificadores e amarrações), 7 (tipos primitivos), 9 (tipos compostos)  
**Responsável:** Integrante 1 — Artur Gil  
**Código-fonte completo:** [`pascal/01-contexto-e-tipos/cadastro_produto.pas`](../../pascal/01-contexto-e-tipos/cadastro_produto.pas) · [`rust/01-contexto-e-tipos/cadastro_produto.rs`](../../rust/01-contexto-e-tipos/cadastro_produto.rs)  
**Ambiente:** `fpc 3.2.2` (`-Miso`, ISO 7185) · `rustc 1.93.1` (Edição 2024) — Ubuntu 26.04.1 LTS (WSL2)

## O problema

Implementar o mesmo cálculo simples de pedido nas duas linguagens:
1. Declarar constantes e tipos primitivos (inteiro, ponto flutuante, booleano, caractere).
2. Definir um registro (`record`) / estrutura (`struct`) `Produto`.
3. Definir uma função `CalcularTotal` / `calcular_total` que retorna `0.0` se o item não estiver em estoque, aplica 10% de desconto quando `quantidade >= 5` e exibe os dados formatados.

O objetivo é comparar **clareza (legibilidade)**, **explícito vs. inferido**, **mutabilidade** e **garantias estáticas**.

## Solução em Pascal clássico (ISO 7185)

```pascal
const
  TAXA_DESCONTO = 0.10;
  QTD_MIN_DESCONTO = 5;

type
  TNomeCurto = packed array [1..12] of char;
  TProduto = record
    codigo: integer;
    nome: TNomeCurto;
    categoria: char;
    precoUnitario: real;
    quantidade: integer;
    emEstoque: boolean;
  end;

function CalcularTotal(p: TProduto): real;
var
  bruto: real;
begin
  if not p.emEstoque then
    CalcularTotal := 0.0
  else
  begin
    bruto := p.precoUnitario * p.quantidade;
    if p.quantidade >= QTD_MIN_DESCONTO then
      CalcularTotal := bruto * (1.0 - TAXA_DESCONTO)
    else
      CalcularTotal := bruto;
  end;
end;
```

**Compilação e execução:**

```bash
fpc -Miso cadastro_produto.pas && ./cadastro_produto
```

**Saída observada ([`pascal_cadastro_produto.txt`](../experimentos/01-contexto-e-tipos/pascal_cadastro_produto.txt)):**

```text
Produto: Teclado Mec. (Codigo 101)
Categoria: P | Em estoque:  true
Preco unitario: 250.00 | Qtd: 6
Total final: 1350.00
```

## Solução em Rust (Edição 2024)

```rust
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
```

**Compilação e execução:**

```bash
rustc --edition=2024 cadastro_produto.rs -o cadastro_produto && ./cadastro_produto
```

**Saída observada ([`rust_cadastro_produto.txt`](../experimentos/01-contexto-e-tipos/rust_cadastro_produto.txt)):**

```text
Produto: Teclado Mec. (Codigo 101)
Categoria: P | Em estoque: true
Preco unitario: 250.00 | Qtd: 6
Total final: 1350.00
```

## Comparação e análise (mecanismo → decisão → trade-off)

| Critério | Pascal clássico (ISO 7185) | Rust (Edição 2024) |
|---|---|---|
| **Declaração de variáveis/tipos** | Seções rígidas (`const`, `type`, `var`) antes de `begin`; tipo sempre explícito em `var`. | `let` próximo ao uso, com inferência local (`let bruto = ...`, `let total_final = ...`). |
| **Tipos numéricos** | `p.precoUnitario * p.quantidade`: promove `integer` para `real` na multiplicação. | Exige conversão explícita `f64::from(p.quantidade)`; evita perdas silenciosas de precisão. |
| **Mutabilidade padrão** | `item` em `var` é totalmente mutável campo a campo. | `let item = Produto { ... }` é **imutável por padrão** (alterar campo exige `let mut`). |
| **Passagem do registro** | `p: TProduto` passa por valor (cópia). | `p: &Produto` empresta referência imutável sem copiar a `struct`. |
| **String do nome** | `packed array [1..12] of char` (tamanho fixo exato, sem UTF-8). | `&'static str` (slice UTF-8 imutável com tamanho em execução). |

- **Decisão de projeto:** Pascal priorizou leitura sequencial didática (seções fixas e palavras-chave explícitas como `begin/end`, `record`, `function`), além de aceitar coerção simples de `integer` para `real` em expressões aritméticas. Rust priorizou prevenção de erros em sistemas (conversão explícita `f64::from`, imutabilidade padrão, empréstimo `&Produto` sem cópia implícita e largura numérica exata `u32`/`i32`/`f64`).
- **Trade-off:** clareza estrutural e menor atrito inicial para ensino (Pascal) × garantias estáticas mais rigorosas e controle de cópia/mutabilidade ao custo de maior densidade sintática (`&'static str`, `f64::from`, `&Produto`) (Rust).
