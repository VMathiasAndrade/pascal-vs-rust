# Comparação histórica — obrigatória

Selecionar **pelo menos três diferenças significativas**. Não presumir “antiga = ruim” / “moderna = boa”. Valorizar também simplicidade, controle e previsibilidade de Pascal quando aplicáveis.

## 1. Memória e segurança (Integrante 2)
- Mecanismo em Pascal e Rust: [preencher]
- Decisão histórica de projeto: [preencher]
- Benefícios e custos das duas estratégias: [preencher]
- Evidências de experimentos e referências: [preencher]

## 2. Tipagem, legibilidade e mutabilidade (Integrante 1)
- **Mecanismo e decisão:**
  - *Pascal clássico (ISO 7185, 1970/1990):* exige declarações explícitas em seções fixas (`const`, `type`, `var`) antes de `begin`, adota tipagem estática forte (sem conversão implícita `real -> integer`) com tamanhos abstratos dependentes da implementação (`integer` varia; no modo padrão do Free Pascal 3.2.2 ocupa 2 bytes, `-32768..32767`), torna toda `var` mutável e modela textos sem heap via `packed array [1..N] of char`. Essa decisão buscava máxima clareza pedagógica, independência de palavra de máquina histórica e compilação de passagem única.
  - *Rust (Edição 2024, `rustc 1.93.1`):* permite `let` próximo ao uso com inferência local e *shadowing*, porém impõe **imutabilidade por padrão** (`let` vs. `let mut`), tipos numéricos de largura fixa (`i32`, `u64`, `f64`), `char` Unicode de 4 bytes, uniões discriminadas seguras (`enum` + `match` exaustivo) e strings `&str`/`String` garantidamente em UTF-8 válido. A decisão reflete programação de sistemas moderna em hardware padronizado, onde prevenção de estados acidentais, portabilidade binária e segurança textual valem mais do que a simplicidade inicial da sintaxe.
- **Benefícios, custos e trade-off:**
  - *Onde a solução histórica ainda é valiosa:* a organização fixa (`const`/`type`/`var`), palavras-chave em inglês (`begin`/`end`), subfaixas nativas (`0..10`), arrays com índice arbitrário (`1..4`) e `set of` oferecem excelente legibilidade didática, baixa carga cognitiva inicial e compilação extremamente rápida (`0.4 s` no `fpc`).
  - *Trade-off:* legibilidade explícita e facilidade de aprendizado sem alocação implícita de texto (Pascal ISO 7185) × confiabilidade estática superior (imutabilidade padrão, UTF-8 garantido, ausência de uniões inseguras), portabilidade de representação e concisão por inferência ao custo de maior curva de aprendizado (Rust).
- **Evidências e referências:**
  - [`pascal/01-contexto-e-tipos/cadastro_produto.pas`](../pascal/01-contexto-e-tipos/cadastro_produto.pas), [`tipos_e_representacao.pas`](../pascal/01-contexto-e-tipos/tipos_e_representacao.pas), [`strings_iso.pas`](../pascal/01-contexto-e-tipos/strings_iso.pas), [`strings_fpc.pas`](../pascal/01-contexto-e-tipos/strings_fpc.pas) e [`erros/erro_tipo.pas`](../pascal/01-contexto-e-tipos/erros/erro_tipo.pas) (`Error: Incompatible types: got "Real" expected "LongInt"` em `fpc 3.2.2 -Miso`).
  - [`rust/01-contexto-e-tipos/cadastro_produto.rs`](../rust/01-contexto-e-tipos/cadastro_produto.rs), [`tipos_e_representacao.rs`](../rust/01-contexto-e-tipos/tipos_e_representacao.rs), [`strings.rs`](../rust/01-contexto-e-tipos/strings.rs), [`erros/erro_imutabilidade.rs`](../rust/01-contexto-e-tipos/erros/erro_imutabilidade.rs) (`E0384`) e [`erros/erro_string_indice.rs`](../rust/01-contexto-e-tipos/erros/erro_string_indice.rs) (`E0277`).
  - Detalhamento completo e referências em [`docs/01-contexto-e-tipos.md`](01-contexto-e-tipos.md) e [`comparacoes/exemplos-equivalentes/01-contexto-tipos-legibilidade.md`](../comparacoes/exemplos-equivalentes/01-contexto-tipos-legibilidade.md).

## 3. Abstração, TADs e modularização (Integrante 4)
- **Mecanismo e decisão:**
  - *Pascal clássico (ISO 7185, 1970/1990):* não possui sistema nativo de módulos, compilação separada nem modificadores de visibilidade (`public`/`private`). A ocultação de estado é obtida apenas por escopo léxico em subprogramas aninhados (`procedure`/`function` dentro de outro procedimento), decisão coerente com uma linguagem enxuta, didática e compilável em uma única passada. Implementações posteriores como UCSD/Turbo Pascal e Free Pascal adicionaram `unit` (`interface`/`implementation`) e compilação separada (`.ppu`/`.o`), além de extensões OO (`object`/`class`).
  - *Rust (Edição 2024, `rustc 1.99.1`):* adota `struct`/`enum` + `impl`, privacidade por padrão por módulo, reexportação explícita (`pub use`) e compilação separada no nível de *crates* (`.rlib`), refletindo a necessidade moderna de construir bibliotecas reutilizáveis com invariantes verificados estaticamente e zero custo em execução.
- **Benefícios, custos e trade-off:**
  - *Onde a solução histórica ainda brilha:* para programas pequenos e ensino de programação estruturada, o modelo de Pascal em arquivo único e escopo léxico é simples, previsível e dispensa gerenciamento de crates, flags `--extern` ou regras de visibilidade.
  - *Trade-off:* simplicidade conceitual e compilação direta (Pascal ISO 7185) × encapsulamento por campo, TADs com múltiplas instâncias, proteção estática de invariantes e modularidade escalável ao custo de maior complexidade inicial (Rust).
- **Evidências e referências:**
  - [`pascal/04-abstracao-e-modularizacao/contador.pas`](../pascal/04-abstracao-e-modularizacao/contador.pas), [`erros/erro_escopo.pas`](../pascal/04-abstracao-e-modularizacao/erros/erro_escopo.pas) (`Error: Identifier not found "valor"` verificado em `fpc 3.2.2 -Miso`) e [`u_contador.pas`](../pascal/04-abstracao-e-modularizacao/u_contador.pas).
  - [`rust/04-abstracao-e-modularizacao/lib.rs`](../rust/04-abstracao-e-modularizacao/lib.rs), [`contador.rs`](../rust/04-abstracao-e-modularizacao/contador.rs), [`main.rs`](../rust/04-abstracao-e-modularizacao/main.rs) e [`erros/erro_privacidade.rs`](../rust/04-abstracao-e-modularizacao/erros/erro_privacidade.rs) (`error[E0616]` verificado em `rustc 1.99.1`).
  - Detalhamento completo e referências em [`docs/04-abstracao-e-modularizacao.md`](04-abstracao-e-modularizacao.md).
