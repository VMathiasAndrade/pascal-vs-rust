# Rust — Contexto histórico, paradigmas e tipos

**Responsável:** Integrante 1 — Artur Gil.  
**Documentação completa (tópicos 1–10):** [`docs/01-contexto-e-tipos.md`](../../docs/01-contexto-e-tipos.md)  
**Saídas verificadas:** [`comparacoes/experimentos/01-contexto-e-tipos/`](../../comparacoes/experimentos/01-contexto-e-tipos/)

## Arquivos

| Arquivo | Tópicos | Edição | Propósito |
|---|---|---|---|
| `cadastro_produto.rs` | 4, 5, 7, 9 | 2024 | Exemplo equivalente ao Pascal: tipos primitivos, `const`, `struct`, inferência, imutabilidade e função. |
| `escopo.rs` | 5, 6 | 2024 | Demonstração de escopo léxico por blocos `{ ... }`, `const` global e *shadowing* (inclusive com troca de tipo). |
| `tipos_e_representacao.rs` | 7, 8 | 2024 | Primitivos de largura fixa (`i32`, `u64`, `f64`, `bool`), `size_of`, faixas e `char` como Unicode Scalar Value (4 bytes). |
| `tipos_compostos.rs` | 9 | 2024 | `array` `[i32; 4]`, slice `&[i32]`, tupla, `enum` com `match` exaustivo e `HashSet`. |
| `strings.rs` | 10 | 2024 | `&str` e `String` em UTF-8: diferença entre bytes (`.len()`) e escalares Unicode (`.chars().count()`), fatiamento e mutabilidade. |
| `erros/erro_imutabilidade.rs` | 4, 5 | 2024 | **Inválido de propósito:** tentativa de reatribuir variável imutável (`E0384`). |
| `erros/erro_string_indice.rs` | 10 | 2024 | **Inválido de propósito:** tentativa de indexar `String` UTF-8 diretamente por inteiro (`E0277`). |

## Como compilar e executar

Na raiz do repositório (Linux/WSL com `rustc 1.93.1` ou superior):

```bash
bash scripts/rodar_01_contexto_tipos.sh
```

Ou manualmente dentro de `rust/01-contexto-e-tipos/`:

```bash
rustc --edition=2024 cadastro_produto.rs -o cadastro_produto && ./cadastro_produto
rustc --edition=2024 escopo.rs -o escopo && ./escopo
rustc --edition=2024 tipos_e_representacao.rs -o tipos_e_representacao && ./tipos_e_representacao
rustc --edition=2024 tipos_compostos.rs -o tipos_compostos && ./tipos_compostos
rustc --edition=2024 strings.rs -o strings && ./strings

# Falhas de compilação esperadas
rustc --edition=2024 erros/erro_imutabilidade.rs -o erro_imutabilidade
rustc --edition=2024 erros/erro_string_indice.rs -o erro_string_indice
```

## Resultados verificados (`rustc 1.93.1`, Edição 2024)

- Todos os 5 programas válidos compilaram sem avisos e executaram com `exit=0`.
- `erros/erro_imutabilidade.rs` foi rejeitado com `error[E0384]: cannot assign twice to immutable variable \`x\`` (`exit=1`).
- `erros/erro_string_indice.rs` foi rejeitado com `error[E0277]: the type \`str\` cannot be indexed by \`{integer}\`` (`exit=1`).
