# Roteiro — Integrante 1 (slides 1, 2 e 3) — 3min45s

**Responsável:** Artur Gil  
**Tópicos correspondentes no repositório:** 1–10 em [`docs/01-contexto-e-tipos.md`](01-contexto-e-tipos.md)  
**Experimento principal:** [`comparacoes/exemplos-equivalentes/01-contexto-tipos-legibilidade.md`](../comparacoes/exemplos-equivalentes/01-contexto-tipos-legibilidade.md)

---

## Slide 1 — Título, integrantes, questão central e GitHub (0:30)

**Conteúdo sugerido para o slide:**
- **Título:** Pascal × Rust: Decisões de Projeto entre Gerações
- **Integrantes:** Artur Gil, Leonardo Henrique, Rafaella Pinheiro, Tariky Campos e Vitor Mathias (UFV — Campus Florestal)
- **Questão orientadora:** *Como diferentes decisões de projeto, tomadas em contextos históricos distintos, influenciam as características, os mecanismos e os trade-offs de uma linguagem de programação?*
- **Link do repositório público:** `<URL do repositório no GitHub>`
- **Versões analisadas:** Pascal clássico (ISO/IEC 7185:1990, testado em Free Pascal `3.2.2` com `-Miso` e `-Mfpc`) × Rust (Edição 2024, `rustc 1.93.1`+).

**Fala sugerida:**
1. Apresentar o tema do grupo (Pascal × Rust) e os cinco integrantes.
2. Destacar a pergunta central do trabalho: comparar como escolhas de projeto feitas em 1970 e na década de 2010–2020 moldam legibilidade, confiabilidade e segurança.
3. Informar que o repositório completo no GitHub contém os 29 tópicos analisados e testados, e que a apresentação foca nos contrastes mais relevantes.

---

## Slide 2 — Contexto histórico, implementação e paradigmas (1:15)

**Conteúdo sugerido para o slide:**
- **Pascal (1970 — Niklaus Wirth / ISO 7185):**
  - Criado para **ensino de programação estruturada** e **compilação rápida em passagem única**.
  - Paradigma **imperativo/procedural** (dialetos posteriores como FPC/Delphi adicionaram OO).
  - Implementação: compilação AOT (e P-code histórico), runtime mínimo.
- **Rust (2006–2015 / Edição 2024 — Graydon Hoare / Mozilla / Rust Foundation):**
  - Criado para **programação de sistemas com segurança de memória sem garbage collector** e concorrência segura.
  - **Multiparadigma:** imperativo de sistemas + forte influência funcional (`let` imutável, expressões, `enum` + `match`, closures) + traits sem herança.
  - Implementação: compilação AOT via LLVM, runtime praticamente nulo (`no_std` possível).

**Fala sugerida:**
1. Pascal e Rust não são "antiga ruim vs. moderna boa": elas resolvem problemas de épocas diferentes.
2. Em 1970, Wirth reagia à complexidade do ALGOL 68; precisava de uma linguagem simples de ensinar e fácil de compilar em hardware limitado. Por isso Pascal separa declarações antes do código e adota um paradigma estruturado uniforme.
3. Na década de 2010, o gargalo deixou de ser a memória do compilador e passou a ser segurança e concorrência em sistemas críticos escritos em C/C++. Rust aceita um compilador pesado (LLVM + borrow checker) para garantir segurança em tempo de compilação sem coletor de lixo.

---

## Slide 3 — Tipos, legibilidade e experimento equivalente (2:00)

**Conteúdo sugerido para o slide:**
Comparação lado a lado resumida de [`cadastro_produto.pas`](../pascal/01-contexto-e-tipos/cadastro_produto.pas) × [`cadastro_produto.rs`](../rust/01-contexto-e-tipos/cadastro_produto.rs) (saída idêntica: `Total final: 1350.00`):
- **Pascal (`-Miso`):**
  - Seções explícitas `const` / `type` / `var` antes de `begin`.
  - `nome: packed array [1..12] of char` (ISO 7185 não tem `string` nativa!).
  - `p.precoUnitario * p.quantidade` (coerção automática `integer -> real`).
- **Rust (Edição 2024):**
  - `let` perto do uso com inferência local (`let total = calcular_total(&item);`), **imutável por padrão**.
  - Tipos de largura fixa (`i32`, `u32`, `f64`, `char` Unicode 4 bytes) e `&str`/`String` em UTF-8 válido.
  - Conversão explícita `f64::from(p.quantidade)` e empréstimo `&Produto`.
- **Destaques extras testados (tópicos 8 e 10):**
  - `SizeOf(integer) = 2 bytes` no FPC padrão vs `i32 = 4 bytes` fixos em Rust.
  - `rust/erros/erro_imutabilidade.rs` (`E0384`) e `erro_string_indice.rs` (`E0277`).

**Fala sugerida:**
1. Mostrar o mesmo problema (`Produto` + `calcular_total`) nas duas linguagens.
2. Em Pascal, a leitura é didática e organizada em blocos fixos (`const`, `type`, `var`), e a linguagem abstrai detalhes de máquina — inclusive, no modo padrão do Free Pascal, `integer` tem 2 bytes por compatibilidade histórica, e a norma ISO nem sequer tem `string` dinâmica.
3. Em Rust, trocamos um pouco dessa simplicidade inicial por garantias fortes: variáveis são imutáveis por padrão, inteiros têm tamanho fixo (`i32`, `u32`), strings garantem UTF-8 válido e conversões numéricas são explícitas (`f64::from`).
4. Concluir com o trade-off central do Bloco 1: **legibilidade explícita e facilidade de aprendizado** em Pascal × **confiabilidade estática, portabilidade binária e concisão após aprendizado** em Rust.

---

## Perguntas prováveis e fontes para os slides

- *Pascal clássico tinha `string`?* Não. A norma ISO 7185 usa `packed array [1..N] of char`. `ShortString` e `AnsiString` são extensões do Turbo/Free Pascal.
- *Por que Rust não deixa fazer `s[0]` em uma `String`?* Porque `String` em Rust é UTF-8 válido: um caractere pode ter de 1 a 4 bytes, então `s[0]` seria ambíguo (byte vs caractere) ou não seria $O(1)$.
- *Por que `SizeOf(integer)` deu 2 bytes no FPC?* No modo padrão `-Mfpc`, o Free Pascal preserva compatibilidade com Turbo Pascal 16 bits (`-32768..32767`). Em Rust, `i32` é sempre 4 bytes por especificação.
- **Fontes principais:**
  - ISO/IEC 7185:1990 (<https://standardpascal.org/iso7185.html>) e Wirth (1971), *The Programming Language Pascal*.
  - Free Pascal *Reference Guide* (<https://www.freepascal.org/docs.html>).
  - *The Rust Programming Language* & *The Rust Reference* (<https://doc.rust-lang.org/>).
