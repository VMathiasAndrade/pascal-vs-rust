# Bloco 1 — Contexto histórico, paradigmas e tipos (tópicos 1–10)

**Responsável:** Integrante 1 — Artur Gil  
**Tópicos:** 1–10 · **Slides:** 1–3 · **Tempo previsto:** 3min45s  
**Código-fonte:** [`pascal/01-contexto-e-tipos/`](../pascal/01-contexto-e-tipos/) · [`rust/01-contexto-e-tipos/`](../rust/01-contexto-e-tipos/)  
**Exemplo equivalente lado a lado:** [`comparacoes/exemplos-equivalentes/01-contexto-tipos-legibilidade.md`](../comparacoes/exemplos-equivalentes/01-contexto-tipos-legibilidade.md)  
**Saídas dos experimentos:** [`comparacoes/experimentos/01-contexto-e-tipos/`](../comparacoes/experimentos/01-contexto-e-tipos/)

---

## Ambiente utilizado e nota metodológica

| Item | Versão / Especificação | Status na máquina |
|---|---|---|
| Sistema operacional | Ubuntu 26.04.1 LTS (WSL2, `x86_64`) | Verificado |
| Pascal (norma de referência) | Pascal clássico — ISO/IEC 7185:1990 | Referência teórica |
| Pascal (compilador) | Free Pascal Compiler (`fpc`) `3.2.2+dfsg-49` (modos `-Miso` e padrão `-Mfpc`) | Instalado e testado |
| Rust | `rustc 1.93.1 (01f6ddf75 2026-02-11)` — Edição 2024 | Instalado e testado |

> **Nota metodológica:** A norma clássica do Pascal (**ISO/IEC 7185:1990**, derivada do relatório de Wirth de 1971/1973) difere significativamente de implementações modernas como o **Free Pascal 3.2.2** (`-Mfpc`). Recursos como `ShortString`, `AnsiString`, `SizeOf`, `Low`/`High`, `LongInt`/`Int64` e `unit` **não** pertencem ao Pascal ISO 7185. Ao longo dos tópicos 1–10 e nos códigos de experimento, cada recurso é explicitamente atribuído ao Pascal clássico (`-Miso`) ou à extensão do Free Pascal (`-Mfpc`).

### Como reproduzir todos os experimentos do Bloco 1

Na raiz do repositório:

```bash
bash scripts/rodar_01_contexto_tipos.sh
```

O script compila e executa os 6 programas Pascal, os 5 programas Rust e os 3 testes de erro de compilação esperado, gravando todas as saídas em [`comparacoes/experimentos/01-contexto-e-tipos/`](../comparacoes/experimentos/01-contexto-e-tipos/) e removendo os binários temporários ao final.

---

## 1. Contexto histórico

**Exigência da especificação:** Origem, período de criação, projetistas, objetivos e domínio de aplicação.

### Pascal (1968–1970; ISO/IEC 7185:1990)
- **Origem e projetista:** Projetada por **Niklaus Wirth** na ETH Zurich (Suíça), entre 1968 e 1970, com implementação inicial no CDC 6000 em 1970 e publicação da definição em 1971 (*The Programming Language Pascal*, *Acta Informatica*). Padronizada internacionalmente como **ISO 7185** (1983, revisada como ISO/IEC 7185:1990).
- **Objetivos e motivação:** Wirth participou do comitê do ALGOL 68, mas discordou da complexidade excessiva da proposta. Criou o Pascal com dois objetivos explícitos: (1) fornecer uma linguagem sistemática, limpa e disciplinada para **ensino de programação estruturada**; e (2) permitir implementação confiável e eficiente em compiladores de passagem única para os computadores da época.
- **Domínio de aplicação:** Ensino de algoritmos e estruturas de dados, programação acadêmica e, posteriormente (via dialetos como UCSD Pascal, Turbo Pascal e Delphi), desenvolvimento de aplicações desktop comerciais e sistemas de pequeno/médio porte (como os primeiros softwares do Apple Lisa/Macintosh).

### Rust (2006–2015; Edição 2024)
- **Origem e projetistas:** Iniciada em 2006 como projeto pessoal de **Graydon Hoare** na Mozilla Research; patrocinada pela Mozilla a partir de 2009 e amadurecida por uma ampla equipe e comunidade até a versão **1.0 em maio de 2015** (hoje mantida sob a Rust Foundation). A versão analisada neste trabalho é a **Edição 2024**, estabilizada com o compilador `rustc 1.85+` (testada em `rustc 1.93.1`).
- **Objetivos e motivação:** Resolver o dilema histórico da programação de sistemas (C/C++): entregar **controle de baixo nível e desempenho previsível sem coletor de lixo (GC)**, eliminando simultaneamente vulnerabilidades críticas de memória (use-after-free, buffer overflow, data races) e facilitando **concorrência segura** em arquiteturas multicore modernas.
- **Domínio de aplicação:** Programação de sistemas (motores de navegador como Servo, componentes do kernel Linux e Windows), serviços web/rede de alto desempenho, WebAssembly, ferramentas de linha de comando e sistemas embarcados.

### Comparação e trade-offs
- **Mecanismo → decisão de projeto:** Pascal nasce da reação contra a complexidade de sistemas nos anos 1960–70, priorizando simplicidade de ensino e compilação rápida em hardware limitado. Rust nasce 40 anos depois diante de hardware multicore, redes ubíquas e falhas de segurança milionárias em C/C++, transferindo verificações complexas para o compilador em máquinas modernas com ampla memória e poder de processamento.
- **Vantagens, desvantagens e trade-off:**
  - *Pascal:* modelo enxuto e rápido de dominar; porém insuficiente para requisitos modernos de concorrência, abstração em grande escala e isolamento seguro de memória sem disciplina manual.
  - *Rust:* oferece garantias de segurança e concorrência sem precedentes em linguagens sem GC; porém possui curva de aprendizado acentuada e tempos de compilação consideravelmente maiores.
  - **Trade-off:** simplicidade pedagógica e compilação rápida (anos 1970) × garantias formais estáticas para sistemas críticos concorrentes (anos 2010–2020).

### Referências
- Wirth, N. *The Programming Language Pascal*. Acta Informatica, v. 1, p. 35–63, 1971.
- ISO/IEC 7185:1990 — *Information technology — Programming languages — Pascal*. <https://standardpascal.org/iso7185.html>
- Klabnik, S.; Nichols, C. *The Rust Programming Language* — Foreword & Introduction. <https://doc.rust-lang.org/book/>
- *The Rust Edition Guide* — Rust 2024 Edition. <https://doc.rust-lang.org/edition-guide/rust-2024/>

---

## 2. Paradigmas

**Exigência da especificação:** Paradigmas suportados, características predominantes e eventual natureza multiparadigma.

### Pascal (ISO 7185 e Free Pascal 3.2.2)
- **Paradigma predominante:** **Imperativo e estruturado** (procedural), com fluxo controlado por sequência, seleção (`if`, `case`) e iteração (`for`, `while`, `repeat..until`), além de decomposição hierárquica em `procedure` e `function` (incluindo aninhamento léxico).
- **Extensões em dialetos modernos:** O Pascal ISO 7185 é puramente procedural. Implementações posteriores como Turbo Pascal 5.5, Delphi e Free Pascal (`-Mfpc` / `-Mobjfpc`) adicionaram **orientação a objetos** (`object`, `class`, herança e polimorfismo dinâmico), configurando uma natureza híbrida nos dialetos modernos.

### Rust (Edição 2024)
- **Natureza multiparadigma:** Embora fundamentalmente **imperativa e estruturada** para controle direto de estado e hardware, Rust incorpora fortemente influências de outros dois paradigmas:
  1. **Programação funcional:** imutabilidade por padrão (`let`), funções como valores de primeira classe, *closures*, iteradores preguiçosos (`.iter().map().filter()`), tipos algébricos (`enum`), *pattern matching* exaustivo (`match`) e expressões que retornam valores.
  2. **Abstração baseada em traits (orientação a dados/comportamentos sem herança):** composição por `struct` + `impl` + `trait` em vez de hierarquias de classes com herança de implementação.

### Código e resultado do experimento
- Em [`cadastro_produto.pas`](../pascal/01-contexto-e-tipos/cadastro_produto.pas), a lógica segue o estilo procedural clássico: `procedure`/`function` operando sobre `record` mutável (`item.codigo := 101; ... totalFinal := CalcularTotal(item);`).
- Em [`cadastro_produto.rs`](../rust/01-contexto-e-tipos/cadastro_produto.rs), o cálculo usa expressão condicional `if ... else` que retorna diretamente o `f64` sem variável intermediária mutável (`totalFinal := ...`), combinando estilo imperativo com expressões funcionais.
- Em [`tipos_compostos.rs`](../rust/01-contexto-e-tipos/tipos_compostos.rs), `match` sobre `enum Forma` exemplifica *pattern matching* funcional com checagem de exaustividade.

### Comparação e trade-offs
- **Decisão de projeto:** Pascal consolidou o paradigma estruturado de Dijkstra/Wirth (eliminação do uso indiscriminado de `goto`, blocos bem delimitados e dados separados de rotinas). Rust sintetiza imperativo de sistemas com ergonomia funcional e composição via *traits*, evitando os problemas de acoplamento da herança clássica de POO.
- **Consequências:**
  - *Legibilidade e aprendizado:* o paradigma único e uniforme de Pascal torna o modelo mental imediato para iniciantes.
  - *Expressividade e confiabilidade:* imutabilidade padrão e *pattern matching* em Rust reduzem estados inválidos e ramificações esquecidas, porém exigem domínio de conceitos de múltiplos paradigmas simultaneamente.
  - **Trade-off:** uniformidade paradigmática e baixa carga cognitiva (Pascal) × expressividade multiparadigma e composição segura sem herança (Rust).

### Referências
- Wirth, N. *Algorithms + Data Structures = Programs*. Prentice-Hall, 1976.
- *The Rust Reference* — Expressions, Types, Traits. <https://doc.rust-lang.org/reference/>

---

## 3. Implementação

**Exigência da especificação:** Compilação, interpretação, bytecode, JIT ou estratégias híbridas; diferenciar a linguagem de suas implementações.

### Pascal (linguagem vs. implementações)
- **A linguagem (ISO 7185) não impõe estratégia única**, mas foi projetada especificamente para **compilação nativa em uma única passada** (*one-pass compiler*).
- **Implementações históricas e modernas:**
  - *CDC 6000 Pascal (1970):* compilador nativo escrito pelo grupo de Wirth.
  - *Pascal-P / UCSD Pascal (anos 1970):* gerava **bytecode portátil (P-code)** executado por uma máquina virtual (*P-machine*), estratégia híbrida que inspirou arquiteturas portáteis posteriores.
  - *Turbo Pascal (1983) e Free Pascal (`fpc 3.2.2`):* **compilação nativa direta** (AOT) para código de máquina (`x86_64`, `aarch64`, etc.), com **runtime mínimo** (RTL — *Run-Time Library*, sem máquina virtual nem garbage collector).

### Rust (linguagem vs. implementações)
- **Compilação nativa AOT:** O compilador oficial **`rustc`** traduz código Rust para código de máquina nativo utilizando majoritariamente o *backend* **LLVM** (além de *backends* experimentais como Cranelift e GCC/`rustc_codegen_gcc`). Não utiliza bytecode nem JIT em produção.
- **Runtime:** Rust possui um **runtime praticamente nulo** (*zero-cost abstractions*, sem GC, sem VM). Em ambientes `no_std` (kernel, microcontroladores), sequer exige alocador padrão ou sistema operacional; em aplicações padrão (`std`), há apenas inicialização mínima de pilha, alocador e `main`.
- **Diferenciação linguagem × compilador:** Embora a especificação formal completa ainda esteja em evolução (com esforços como *Ferrocene* e a *Rust Reference*), `rustc` define o compilador de referência, e alternativas como `gccrs` estão em desenvolvimento.

### Evidência experimental
- Em [`pascal_cadastro_produto_compilacao.txt`](../comparacoes/experimentos/01-contexto-e-tipos/pascal_cadastro_produto_compilacao.txt), `fpc -Miso cadastro_produto.pas` compila e liga 54 linhas em **0.4 s** gerando binário ELF nativo x86-64.
- Em `rustc --edition=2024 cadastro_produto.rs -o cadastro_produto`, `rustc 1.93.1` realiza análise de tipos, checagem de *borrow/lifetimes* e geração de código via LLVM produzindo binário nativo ELF x86-64 sem VM nem dependências externas em execução.

### Comparação e trade-offs
- **Decisão de projeto:** Tanto `fpc` quanto `rustc` optam por compilação AOT nativa com runtime mínimo para alcançar alta eficiência de execução e independência de VM. A diferença está no **pipeline do compilador**: Pascal foi desenhado para análise léxica/sintática de passagem única (daí a obrigatoriedade de declarar `const`/`type`/`var` antes de `begin` e de usar `forward` para recursão mútua); Rust usa múltiplas representações intermediárias (AST → HIR → MIR → LLVM IR) para provar segurança de memória e aplicar otimizações agressivas.
- **Consequências:**
  - *Eficiência em compilação vs. execução:* `fpc` compila quase instantaneamente; `rustc` é mais lento ao compilar (análise estática pesada e LLVM), mas gera código altamente otimizado com segurança verificada.
  - *Portabilidade:* histórica via P-code em Pascal-P; hoje via múltiplos *targets* LLVM em Rust e múltiplos *targets* nativos no `fpc`.
  - **Trade-off:** velocidade extrema de compilação e simplicidade de arquitetura do compilador (Pascal) × otimização profunda e provas estáticas no pipeline de compilação (Rust).

### Referências
- Free Pascal Compiler — *Programmer's Guide* & *Compiler architecture*. <https://www.freepascal.org/docs.html>
- Pemberton, S.; Daniels, M. *Pascal Implementation: The P4 Compiler*. Ellis Horwood, 1982.
- *Rust Compiler Development Guide* (HIR, MIR, Codegen/LLVM). <https://rustc-dev-guide.rust-lang.org/>

---

## 4. Propriedades desejáveis

**Exigência da especificação:** Comparar pelo menos três propriedades entre legibilidade, redigibilidade, confiabilidade, eficiência, facilidade de aprendizado, ortogonalidade, modificabilidade, reusabilidade e portabilidade.

Foram avaliadas **cinco propriedades centrais** com base nos experimentos executados:

| Propriedade | Pascal (ISO 7185 / FPC) | Rust (Edição 2024) | Consequência observada |
|---|---|---|---|
| **Legibilidade** | Palavras-chave em inglês (`begin`/`end`, `and`/`or`), seções fixas (`const`, `type`, `var`) dão leitura top-down previsível. | Sintaxe estilo C (`{}`), inferência local e expressões encadeadas são mais concisas, porém símbolos (`&`, `'a`, `::`, `<>`) exigem familiaridade. | Pascal destaca-se pela clareza didática em blocos pequenos; Rust reduz ruído repetitivo em bases grandes. |
| **Confiabilidade** | Tipagem estática forte (ex.: `erro_tipo.pas` impede `integer := real`) e verificação de subfaixas; porém ponteiros sem checagem de vida útil, ausência de imutabilidade em `var` e `variant record` sem proteção em acesso direto. | Tipagem forte, imutabilidade padrão (`E0384` em `erro_imutabilidade.rs`), ausência de `null` (`Option`), *borrow checker*, `match` exaustivo e UTF-8 validado (`E0277` em `erro_string_indice.rs`). | Rust eleva drasticamente a confiabilidade em compilação; Pascal confia na disciplina do programador após checagem básica de tipos. |
| **Facilidade de aprendizado** | Projetada para ensino: poucos conceitos ortogonais fundamentais bastam para escrever programas completos rapidamente. | Curva inicial íngreme: mesmo tarefas simples exigem entender `let` vs `let mut`, `&str` vs `String`, ownership e borrowing. | Pascal reduz o atrito inicial; Rust desloca o esforço para o início da aprendizagem em troca de menos bugs em produção. |
| **Redigibilidade** | Mais verbosa: exige declaração antecipada de todas as variáveis no cabeçalho, `begin/end` frequentes e falta de inferência ou generics no ISO 7185. | Alta concisão com inferência (`let total = ...`), expressões de retorno implícito e abstrações genéricas reutilizáveis, ainda que anotações de lifetime e `mut` exijam precisão. | Rust favorece produtividade em projetos complexos após domínio da linguagem; Pascal exige mais código repetitivo. |
| **Eficiência e Portabilidade** | Compilação nativa rápida (`fpc`); porém na ISO 7185 tamanhos de `integer`/`real` são dependentes da implementação (`2` bytes no modo padrão do FPC vs `4` em outros compiladores). | Compilação via LLVM com abstrações de custo zero e larguras de tipos primitivas explicitamente definidas (`i32`, `f64`, `char` USV), aumentando a portabilidade semântica. | Rust oferece maior previsibilidade portável de representação binária; Pascal oferece compilação extremamente leve. |

### Evidência experimental
- **Confiabilidade por tipagem e imutabilidade:**
  - [`erros/erro_tipo.pas`](../pascal/01-contexto-e-tipos/erros/erro_tipo.pas) (`fpc -Miso`): rejeitado com `Error: Incompatible types: got "Real" expected "LongInt"` ([saída](../comparacoes/experimentos/01-contexto-e-tipos/pascal_erro_tipo_compilador.txt)).
  - [`erros/erro_imutabilidade.rs`](../rust/01-contexto-e-tipos/erros/erro_imutabilidade.rs) (`rustc --edition=2024`): rejeitado com `error[E0384]: cannot assign twice to immutable variable 'x'` ([saída](../comparacoes/experimentos/01-contexto-e-tipos/rust_erro_imutabilidade_compilador.txt)).
- **Trade-off geral:** Pascal maximiza **facilidade de aprendizado** e **legibilidade explícita para iniciantes**; Rust maximiza **confiabilidade estática** e **eficiência/portabilidade em sistemas reais**, aceitando menor facilidade de aprendizado inicial.

### Referências
- Sebesta, R. W. *Concepts of Programming Languages*, Cap. 1 (Language Evaluation Criteria).
- ISO/IEC 7185:1990; *The Rust Programming Language* (Cap. 3).

---

## 5. Identificadores e amarrações

**Exigência da especificação:** Regras de nomes, declaração, definição, inferência e amarrações relevantes.

### Pascal (ISO 7185 e Free Pascal 3.2.2)
- **Regras de identificadores:** Começam com letra (`A–Z`, `a–z`) seguidos de letras ou dígitos. **Importante:** na norma ISO 7185, o caractere sublinhado (`_`) **não** faz parte dos identificadores (o Free Pascal admite `_` como extensão). **Insensível a maiúsculas/minúsculas** (*case-insensitive*): `CalcularTotal` e `calculartotal` são o mesmo identificador.
- **Declaração, definição e inferência:** Toda declaração de `const`, `type`, `var`, `procedure` e `function` ocorre em seções fixas antes do bloco `begin`. **Não há inferência de tipos** em variáveis (`var`): o tipo é sempre explícito (exceto constantes sem tipo em `const`, como `TAXA_DESCONTO = 0.10`, cujo tipo é inferido pelo literal).
- **Amarrações relevantes:**
  - *Tipo:* estática (em compilação), vinculação explícita na seção `var`.
  - *Armazenamento/tempo de vida:* estático para variáveis globais de `program`; na pilha (automático por ativação) para locais; explícito no heap para ponteiros (`New`/`Dispose`).
  - *Valor:* amarração dinâmica por atribuição (`:=`); toda `var` é mutável.

### Rust (Edição 2024)
- **Regras de identificadores:** Começam com letra Unicode (ou `_`) seguida de letras, dígitos ou `_` (nomenclatura idiomática: `snake_case` para variáveis/funções, `PascalCase` para tipos, `SCREAMING_SNAKE_CASE` para constantes). **Sensível a maiúsculas/minúsculas** (*case-sensitive*). Permite *raw identifiers* (`r#match`) para compatibilidade entre edições.
- **Declaração, definição e inferência:** Declarações `let` podem aparecer em qualquer ponto de um bloco, próximas ao primeiro uso. **Inferência local bidirecional de tipos** via algoritmo Hindley-Milner adaptado: `let total_final = calcular_total(&item);` infere `f64` sem anotação redundante; contudo, assinaturas de funções (`fn`), `struct`, `const` e `static` **exigem tipos explícitos**.
- **Amarrações relevantes:**
  - *Imutabilidade padrão:* `let x = 10;` cria vínculo imutável; mutabilidade exige `let mut`.
  - *Shadowing:* um novo `let x = ...` cria uma **nova amarração** com novo tipo e novo endereço lógico, em vez de reatribuir a anterior.
  - *Tempo de vida e propriedade:* vinculados estaticamente pelo compilador (análise de *lifetimes* e `Drop` ao fim do escopo).

### Código e resultado do experimento
- Em [`cadastro_produto.pas`](../pascal/01-contexto-e-tipos/cadastro_produto.pas), todas as variáveis (`item`, `totalFinal`, `bruto`) são declaradas antecipadamente com tipo explícito em `var`.
- Em [`cadastro_produto.rs`](../rust/01-contexto-e-tipos/cadastro_produto.rs), `let total_final = calcular_total(&item);` e `let bruto = ...;` têm seus tipos inferidos pelo compilador, enquanto `const TAXA_DESCONTO: f64` exige tipo explícito.
- Em [`escopo.rs`](../rust/01-contexto-e-tipos/escopo.rs), `let entrada = "1234"; let entrada: usize = entrada.len();` demonstra criação de nova amarração de tipo distinto via *shadowing* (saída: `4`).

### Comparação e trade-offs
- **Decisão de projeto:** Pascal separa declarações e comandos para facilitar a leitura rápida do "dicionário de variáveis" de cada rotina e permitir compilação em passagem única. Rust exige tipos explícitos nas fronteiras de interface (`fn`, `struct`, `const`) para documentação e checagem modular, mas infere tipos dentro dos corpos de função para reduzir verbosidade.
- **Consequências:**
  - *Case-insensitivity vs. case-sensitivity:* Pascal evita colisões sutis entre `valor` e `Valor`, mas impede a convenção visual moderna de distinguir tipos (`Produto`) de instâncias (`produto`) apenas pela capitalização.
  - *Inferência local:* melhora a **redigibilidade** em Rust sem perder tipagem estática; em funções muito longas, porém, pode reduzir a **legibilidade** imediata sem apoio de IDE/inlay hints.
  - **Trade-off:** uniformidade e explicitude total antes do código (Pascal) × concisão local com contratos explícitos nas assinaturas (Rust).

### Referências
- ISO/IEC 7185:1990 — Seção 6.1.3 (*Identifiers*) e Seção 6.5 (*Declarations and definitions*).
- *The Rust Reference* — Identifiers, Statements (`let`), Type inference. <https://doc.rust-lang.org/reference/>

---

## 6. Escopo

**Exigência da especificação:** Tipo de escopo utilizado e demonstração prática por código.

### Pascal (ISO 7185)
- **Tipo de escopo:** **Escopo léxico (estático)** com suporte a **aninhamento arbitrário de subprogramas** (`procedure` e `function` declarados dentro de outros procedimentos/funções).
- **Regras:** Um identificador é visível no bloco onde foi declarado e em todos os blocos internos, a menos que um bloco interno declare outro identificador com o mesmo nome (*ocultamento/shadowing*). Não há escopo por blocos internos arbitrários de comando (`begin ... end` não cria novo escopo de variáveis em Pascal).

### Rust (Edição 2024)
- **Tipo de escopo:** **Escopo léxico (estático) em nível de bloco (`{ ... }`)**, além de escopo de módulo (`mod`) e crate.
- **Regras:** Qualquer par de chaves `{ ... }` cria um novo escopo léxico para variáveis e destrói os recursos locais (`Drop`) ao fechar a chave. Rust **não** permite que uma `fn` aninhada acesse variáveis locais da função envolvente (ao contrário de `procedure` aninhada em Pascal); para capturar ambiente local em Rust usam-se explicitamente **closures** (`|...| { ... }`). Por outro lado, Rust suporta **shadowing no mesmo bloco** com múltiplos `let`.

### Código e resultado do experimento
- **Pascal ([`escopo.pas`](../pascal/01-contexto-e-tipos/escopo.pas)):**
  - `x` global vale `10`. `Externa` declara um `x` local (`20`) e chama a aninhada `Interna`, que lê `x = 20` (de `Externa`, não o `x` global) e `param = 5`. Quando `Externa` chama `MostrarGlobal`, esta enxerga o `x` global (`10`), comprovando escopo estático/léxico e não dinâmico.
  - Saída verificada ([`pascal_escopo.txt`](../comparacoes/experimentos/01-contexto-e-tipos/pascal_escopo.txt)):
    ```text
    No programa principal (antes): x global = 10
    Em Externa antes de Interna: x = 20
    Em Interna: x (de Externa) = 20, param = 5, y = 30
    Em MostrarGlobal, x global = 10
    No programa principal (depois): x global = 10
    ```
- **Rust ([`escopo.rs`](../rust/01-contexto-e-tipos/escopo.rs)):**
  - Demonstra `X_GLOBAL` (`10`), `let x = 20` em `externa`, um bloco interno `{ let x = x + 10; let y = 42; }` onde `x = 30`, retorno ao `x = 20` após o fechamento do bloco, shadowing com troca de tipo (`"1234"` → `4`) e `mostrar_global()` enxergando `10`.
  - Saída verificada ([`rust_escopo.txt`](../comparacoes/experimentos/01-contexto-e-tipos/rust_escopo.txt)):
    ```text
    Em main (antes): X_GLOBAL = 10
    Em externa (antes do bloco): x = 20, param = 5
    No bloco interno: x (shadowed) = 30, y = 42
    Em externa (apos o bloco): x = 20
    Shadowing com mudanca de tipo (tamanho de "1234"): 4
    Em mostrar_global, X_GLOBAL = 10
    Em main (depois): X_GLOBAL = 10
    ```

### Comparação e trade-offs
- **Decisão de projeto:** Pascal herda do ALGOL 60 o aninhamento de subprogramas com acesso ao ambiente léxico envolvente (via *static links* na pilha), porém não cria escopos dentro de `begin/end`. Rust usa escopos granulares de bloco `{ ... }` porque cada fim de bloco determina exatamente o ponto de desalocação automática (`Drop`) e o término de empréstimos (*borrows*).
- **Consequências:**
  - *Confiabilidade e gerenciamento de recursos:* escopo por bloco em Rust permite limitar o tempo de vida de variáveis temporárias e *locks* sem criar subfunções.
  - *Modularidade:* a decisão de Rust de não compartilhar locais automaticamente com `fn` internas evita capturas implícitas e torna o fluxo de dados explícito (parâmetros ou closures sujeitas ao *borrow checker*).
  - **Trade-off:** decomposição algorítmica com estado compartilhado por aninhamento (Pascal) × controle granular de tempo de vida em blocos e capturas explícitas (Rust).

### Referências
- ISO/IEC 7185:1990 — Seção 6.2.2 (*Scope*).
- *The Rust Reference* — Block expressions, Scopes, Destructors. <https://doc.rust-lang.org/reference/>

---

## 7. Tipos primitivos

**Exigência da especificação:** Apresentar tipos principais e comparação de pelo menos dois tipos equivalentes.

### Pascal (ISO 7185 e Free Pascal 3.2.2)
- **Quatro tipos primitivos predefinidos na ISO 7185:**
  1. `integer`: inteiro com sinal (faixa dependente da implementação: `-MaxInt..MaxInt`, podendo incluir `-MaxInt-1`).
  2. `real`: ponto flutuante (precisão dependente da implementação).
  3. `boolean`: lógico (`false < true`).
  4. `char`: caractere único (conjunto de caracteres dependente da implementação, tipicamente ASCII / 1 byte).
- **Outros tipos simples da norma:** enumerados (`type TDia = (Seg, Ter, ...)`) e **subfaixas** (`type TNota = 0..10`), recurso marcante de Pascal para restringir valores no próprio sistema de tipos.
- **Extensões do Free Pascal:** `Byte`, `ShortInt`, `SmallInt`, `Word`, `LongInt`, `Int64`, `QWord`, `Single`, `Double`, `Extended`.

### Rust (Edição 2024)
- **Tipos escalares primitivos com largura e semântica padronizadas:**
  1. **Inteiros com e sem sinal:** `i8`, `i16`, `i32`, `i64`, `i128`, `isize` e `u8`, `u16`, `u32`, `u64`, `u128`, `usize` (padrão inferido: `i32`).
  2. **Ponto flutuante (IEEE 754):** `f32` (32 bits) e `f64` (64 bits, padrão inferido).
  3. **Booleano:** `bool` (`true` ou `false`, 1 byte).
  4. **Caractere:** `char` (4 bytes, representa exatamente um **Unicode Scalar Value**).

### Comparação de tipos equivalentes

| Conceito | Pascal (ISO 7185 / FPC) | Rust (Edição 2024) | Diferença-chave |
|---|---|---|---|
| **Inteiro padrão** | `integer` (`2` bytes no FPC padrão; `4` bytes em modo ISO/ObjFPC ou `LongInt`) | `i32` (sempre 4 bytes) e família explícita `i8..i128`, `u8..u128` | Rust padroniza a largura em bits no nome do tipo; ISO 7185 abstrai largura de máquina. |
| **Caractere** | `char` (1 byte, ASCII/estendido) | `char` (4 bytes, Unicode Scalar Value `U+0000..=U+10FFFF` sem surrogates) | Em Pascal `'A'` cabe em 1 byte; em Rust `'🦀'` é nativamente um `char` válido. |
| **Ponto flutuante** | `real` (no FPC x86_64: IEEE 754 `Double` de 8 bytes) | `f64` / `f32` (explicitamente IEEE 754) | Ambos proíbem conversão implícita com inteiro (`erro_tipo.pas`). |
| **Restrição de faixa** | Nativa por subfaixa (`0..10`) | Não há tipo subfaixa nativo (usa-se `newtype` / validação) | Pascal embute restrição de domínio na definição do tipo. |

### Código e resultado do experimento
- Executado em [`tipos_e_representacao.pas`](../pascal/01-contexto-e-tipos/tipos_e_representacao.pas) e [`tipos_e_representacao.rs`](../rust/01-contexto-e-tipos/tipos_e_representacao.rs) (ver detalhes e saídas no Tópico 8).
- Em [`erros/erro_tipo.pas`](../pascal/01-contexto-e-tipos/erros/erro_tipo.pas), atribuir `real` a `integer` falha na compilação; igualmente, em Rust não existe coerção implícita numérica entre `f64` e `i32` (exige `as` ou `From`/`TryFrom`).

### Comparação e trade-offs
- **Decisão de projeto:** Pascal separou tipos numéricos em `integer` e `real` para abstrair a arquitetura subjacente ao estudante, mas acrescentou **subfaixas** para elevar a expressividade de domínio e detecção de erros. Rust, voltada a sistemas portáveis, recusa inteiros de tamanho ambíguo e exige larguras explícitas (`i32`, `u64`, `usize`).
- **Trade-off:** simplicidade didática de poucos tipos primitivos e subfaixas nativas (Pascal) × precisão arquitetural e portabilidade binária garantida pela largura fixa (Rust).

### Referências
- ISO/IEC 7185:1990 — Seção 6.4.2 (*Simple-types*).
- Free Pascal *Reference Guide* — Section 3.1 (*Ordinal types*) e 3.2 (*Real types*). <https://www.freepascal.org/docs.html>
- *The Rust Reference* — Primitive Types (`Numeric types`, `Boolean type`, `Textual types`). <https://doc.rust-lang.org/reference/types.html>

---

## 8. Representação dos tipos

**Exigência da especificação:** Escolher ao menos um tipo de cada linguagem e discutir representação e conjunto de valores, quando definidos pela linguagem.

Para esta análise foram escolhidos e testados **dois pares representativos**: o tipo inteiro (`integer` em Pascal vs. `i32` em Rust) e o tipo caractere (`char` em ambas).

### Pascal (ISO 7185 vs. Free Pascal 3.2.2)
- **`integer`:** A norma ISO 7185 **não fixa** o tamanho em bits nem a codificação (complemento de dois vs. sinal-magnitude). Define apenas a constante `MaxInt`, garantindo que todos os valores no intervalo `-MaxInt .. MaxInt` sejam representáveis. Como resultado, a representação varia entre compiladores: em nosso experimento com Free Pascal 3.2.2 (modo padrão `-Mfpc` em `x86_64`), `SizeOf(integer)` retornou **2 bytes** (`-32768 .. 32767`), herdado da compatibilidade com Turbo Pascal de 16 bits, enquanto `LongInt` retornou **4 bytes** (`-2147483648 .. 2147483647`).
- **`char`:** Representado em **1 byte** (256 valores possíveis, `Ord` de `0` a `255`), suficiente para ASCII de 7 bits ou páginas de código de 8 bits (ISO-8859-1/CP1252), mas incapaz de armazenar diretamente pontos de código Unicode fora desse intervalo.

### Rust (Edição 2024)
- **`i32`:** A especificação do Rust **define rigorosamente** a representação: inteiro com sinal de **32 bits em complemento de dois**, ocupando exatamente **4 bytes**, com conjunto de valores fixo `[-2^31, 2^31 - 1]` (`-2147483648 ..= 2147483647`) em qualquer plataforma. Além disso, o comportamento de *overflow* é definido: gera *panic* em builds de *debug* e *wrapping* (módulo $2^{32}$) em *release* (ou explícito via `checked_add`, `wrapping_add`, `saturating_add`).
- **`char`:** A especificação define que `char` ocupa sempre **4 bytes (32 bits)** e representa um **Unicode Scalar Value** — isto é, valores em `0x0000..=0xD7FF` ou `0xE000..=0x10FFFF` (excluindo *surrogates* UTF-16 `0xD800..=0xDFFF`). O compilador e o runtime garantem essa invariante (valores fora desse conjunto são comportamento indefinido em `unsafe`).
- **`bool` e `f64`:** `bool` ocupa 1 byte com apenas dois padrões de bits válidos (`0x00` = `false`, `0x01` = `true`); `f64` segue rigorosamente **IEEE 754-2008 binary64** (8 bytes).

### Código e resultado do experimento
- **Pascal ([`tipos_e_representacao.pas`](../pascal/01-contexto-e-tipos/tipos_e_representacao.pas)) — saída em [`pascal_tipos_e_representacao.txt`](../comparacoes/experimentos/01-contexto-e-tipos/pascal_tipos_e_representacao.txt):**
  ```text
  SizeOf(integer) = 2 bytes (faixa -32768 .. 32767)
  SizeOf(LongInt) = 4 bytes (faixa -2147483648 .. 2147483647)
  SizeOf(Int64)   = 8 bytes
  SizeOf(real)    = 8 bytes (IEEE 754)
  SizeOf(boolean) = 1 byte (Ord(false)=0, Ord(true)=1)
  SizeOf(char)    = 1 byte (Ord('A')=65, MaxInt=32767)
  ```
- **Rust ([`tipos_e_representacao.rs`](../rust/01-contexto-e-tipos/tipos_e_representacao.rs)) — saída em [`rust_tipos_e_representacao.txt`](../comparacoes/experimentos/01-contexto-e-tipos/rust_tipos_e_representacao.txt):**
  ```text
  char ASCII: 'A' (U+0041) | char Unicode: '🦀' (U+1F980)
  size_of::<i32>()  = 4 bytes (faixa -2147483648 ..= 2147483647)
  size_of::<i64>()  = 8 bytes (faixa -9223372036854775808 ..= 9223372036854775807)
  size_of::<f64>()  = 8 bytes (IEEE 754 binary64)
  size_of::<bool>() = 1 byte (0x00=false, 0x01=true; false as u8=0, true as u8=1)
  size_of::<char>() = 4 bytes (sempre USV: 0x0000..=0xD7FF ou 0xE000..=0x10FFFF)
  ```

### Comparação e trade-offs
- **Decisão de projeto:** Em 1970, arquiteturas variavam drasticamente em tamanho de palavra (24, 36, 48, 60 bits como no CDC 6000); deixar a representação de `integer` aberta permitia a cada compilador Pascal escolher o formato natural da CPU. No século XXI, arquiteturas convergiram para octetos (bytes de 8 bits) e texto global Unicode; Rust fixa a representação binária na especificação para garantir **portabilidade**, **previsibilidade de memória** e **FFI segura**.
- **Trade-off:** adaptação natural ao hardware heterogêneo histórico às custas de portabilidade de faixa numérica (Pascal) × portabilidade exata e suporte nativo a Unicode às custas de 4 bytes por `char` isolado (Rust).

### Referências
- ISO/IEC 7185:1990 — Seção 6.4.2.2 (*Required simple-types*) e 6.7.2.2.
- *The Rust Reference* — Type layout, Primitive types, Undefined behavior (invalid `bool`/`char` bit patterns). <https://doc.rust-lang.org/reference/types.html>

---

## 9. Tipos compostos

**Exigência da especificação:** Produto cartesiano, união, mapeamento, tipos recursivos ou mecanismos equivalentes (comparar pelo menos dois).

Foram comparados **quatro mecanismos compostos**:

| Categoria conceitual | Pascal (ISO 7185) | Rust (Edição 2024) |
|---|---|---|
| **Produto cartesiano** | `record ... end` (campos nomeados, sem métodos na ISO 7185). | `struct` (campos nomeados ou *tuple struct*) e **tuplas** anônimas `(T1, T2, ...)`. |
| **Mapeamento / indexação** | `array [TIndice] of TElemento` (índice pode ser qualquer tipo ordinal discreto: `1..4`, `'a'..'z'`, enumerado). | `[T; N]` (array fixo sempre `0..N-1`), slice `&[T]` (visão com tamanho em execução) e `Vec<T>`/`HashMap<K, V>` na `std`. |
| **União discriminada** | **Registro variante** (`case tag: TTag of ...`), cuja tag é um campo comum que **pode ser sobrescrito** sem atualizar os campos variantes (não garante segurança de memória). | **`enum`** (soma algébrica segura / *tagged union*), onde tag e carga útil são inseparáveis e acessados via `match` exaustivo. |
| **Conjuntos nativos** | **`set of TOrdinal`** nativo na linguagem (representado como mapa de bits compacto com operações `in`, `+`, `*`, `-`). | Não possui `set of` na sintaxe central; usa `HashSet`/`BTreeSet` na biblioteca padrão ou crates de bitflags. |

*(Nota sobre tipos recursivos: em ambas as linguagens, tipos recursivos exigem indireção por ponteiro/caixa — `^TNo` em Pascal e `Box<No>`/`Option<Box<No>>` em Rust — para que o tamanho em memória seja finito e conhecido em compilação, tema aprofundado no Bloco 2.)*

### Código e resultado do experimento
- **Pascal ([`tipos_compostos.pas`](../pascal/01-contexto-e-tipos/tipos_compostos.pas)):**
  - Declara `array [1..4] of integer` (indexação natural a partir de `1`), `record` variante `TForma` (`Circulo` ou `Retangulo`) e `set of TDia` com interseção `uteis * plantao` e teste `Sex in intersecao`.
  - Saída ([`pascal_tipos_compostos.txt`](../comparacoes/experimentos/01-contexto-e-tipos/pascal_tipos_compostos.txt)): soma `34`, média `8.50`, áreas `12.57` e `12.00`, `Sex` na interseção `true`, `Sab` `false`.
- **Rust ([`tipos_compostos.rs`](../rust/01-contexto-e-tipos/tipos_compostos.rs)):**
  - Declara `[i32; 4]` passado como slice `&[i32]` para `somar_slice`, tupla `("LP", 2026, true)`, `enum Forma` tratado por `match` (se um novo caso for adicionado ao `enum`, o compilador obriga atualizar o `match`) e `HashSet<Dia>`.
  - Saída ([`rust_tipos_compostos.txt`](../comparacoes/experimentos/01-contexto-e-tipos/rust_tipos_compostos.txt)): soma `34`, média `8.50`, tupla `(LP, 2026, true)`, áreas `12.57` e `12.00`, interseção idêntica.

### Comparação e trade-offs
- **Decisões de projeto e consequências:**
  1. **Arrays:** Pascal permite índices `1..4` ou `'a'..'z'`, aproximando o código da notação do domínio do problema (maior legibilidade matemática), enquanto Rust fixa `0..N-1` (alinhamento com ponteiros/aritmética de deslocamento em sistemas) mas ganha flexibilidade com *slices* `&[T]` que abstraem o comprimento `N` em funções genéricas.
  2. **Uniões:** o registro variante do Pascal é uma união insegura — nada impede ler `f.largura` após atribuir `f.tipo := Circulo`. O `enum` do Rust torna impossível acessar os dados de uma variante sem validar antes qual variante está ativa, aumentando drasticamente a **confiabilidade**.
  3. **`set of`:** conjuntos nativos em Pascal oferecem sintaxe concisa e eficiência de bitset para domínios ordinais pequenos; Rust mantém a sintaxe central menor delegando conjuntos para a biblioteca padrão (`HashSet`).
- **Trade-off:** ergonomia matemática de índices arbitrários e conjuntos nativos, porém com uniões inseguras (Pascal) × tipos soma seguros com checagem de exaustividade e slices flexíveis, com menor suporte nativo a bitsets na sintaxe (Rust).

### Referências
- ISO/IEC 7185:1990 — Seção 6.4.3 (*Structured-types*: arrays, records, sets).
- *The Rust Reference* — Array types, Tuple types, Struct types, Enumerated types. <https://doc.rust-lang.org/reference/types.html>

---

## 10. Strings

**Exigência da especificação:** Representação, codificação, mutabilidade e operações relevantes.

### Pascal (ISO 7185 vs. Free Pascal 3.2.2)
Aqui reside uma das maiores diferenças entre o Pascal clássico e os dialetos modernos:
- **Pascal clássico (ISO 7185):** **Não existe tipo `string` nativo.** Cadeias de texto são modeladas como **`packed array [1..N] of char`** de comprimento `N` fixo em tempo de compilação.
  - *Codificação:* 1 byte por caractere (ASCII / estendido).
  - *Mutabilidade e operações:* mutável caractere a caractere (`a[1] := 'p'`); comparação relacional (`=`, `<`) só é válida entre arrays de **mesmo comprimento `N`**, exigindo preenchimento manual com espaços à direita (`'Pascal    '`); não há concatenação `+` nativa.
- **Free Pascal 3.2.2 (`-Mfpc`, fora da norma ISO):** introduz tipos específicos:
  - `ShortString`: compatível com Turbo Pascal; array com byte `0` armazenando o comprimento (`0..255`), ocupando sempre **256 bytes** estáticos (`SizeOf = 256`).
  - `AnsiString` (`string` padrão em modo `{$H+}`): alocada dinamicamente no heap, tamanho ilimitado na prática, com contagem de referências e **Copy-on-Write (COW)**; oferece `+`, `Length()`, `Copy()`, `Pos()`. Codificação padrão em bytes (UTF-8 tratado como sequência de bytes, sem validação por caractere em `AnsiString` puro).

### Rust (Edição 2024)
- **Dois tipos complementares na linguagem/biblioteca padrão:**
  1. **`&str` (string slice):** referência imutável composta por ponteiro + comprimento em bytes (`usize`), apontando para texto estático no binário ou fatia de uma `String`.
  2. **`String`:** estrutura proprietária alocada no heap (ponteiro, comprimento em bytes e capacidade), redimensionável e mutável apenas quando vinculada com `mut`.
- **Codificação (invariante UTF-8):** Tanto `&str` quanto `String` garantem em toda operação segura que os bytes formam **UTF-8 válido**. Por essa razão:
  - `.len()` retorna o número de **bytes**, não de caracteres.
  - **Indexação direta `s[0]` é proibida em compilação (`E0277`)**, porque um caractere UTF-8 pode ocupar de 1 a 4 bytes (indexar por caractere não seria $O(1)$ e indexar por byte poderia quebrar um caractere multi-byte no meio). Para percorrer caracteres usa-se `.chars()`.

### Código e resultado do experimento
1. **Pascal ISO 7185 ([`strings_iso.pas`](../pascal/01-contexto-e-tipos/strings_iso.pas)) — [`pascal_strings_iso.txt`](../comparacoes/experimentos/01-contexto-e-tipos/pascal_strings_iso.txt):**
   - `a := 'Pascal    ';` (10 bytes fixos), mutação `a[1] := 'p'; a[7] := '!';` → `[pascal!   ]`.
2. **Free Pascal extensões ([`strings_fpc.pas`](../pascal/01-contexto-e-tipos/strings_fpc.pas)) — [`pascal_strings_fpc.txt`](../comparacoes/experimentos/01-contexto-e-tipos/pascal_strings_fpc.txt):**
   - `ShortString: "Pascal" | Length=6 | SizeOf=256`
   - `AnsiString`: após `copia := dinamica; copia[1] := 'o';`, *copy-on-write* mantém `dinamica` intacta (`"Ola mundo"`) e altera apenas `copia` (`"ola mundo"`).
3. **Rust ([`strings.rs`](../rust/01-contexto-e-tipos/strings.rs)) — [`rust_strings.txt`](../comparacoes/experimentos/01-contexto-e-tipos/rust_strings.txt):**
   - `&str "Olá"`: `4 bytes (UTF-8), 3 escalares Unicode` (`'á'` ocupa 2 bytes em UTF-8!).
   - `String "Rust 2024 🦀"`: `14 bytes, 11 escalares Unicode, capacidade=14 bytes` (`'🦀'` ocupa 4 bytes).
4. **Erro esperado em Rust ([`erros/erro_string_indice.rs`](../rust/01-contexto-e-tipos/erros/erro_string_indice.rs)) — [`rust_erro_string_indice_compilador.txt`](../comparacoes/experimentos/01-contexto-e-tipos/rust_erro_string_indice_compilador.txt):**
   - `let c = s[0];` falha em compilação com `error[E0277]: the type 'str' cannot be indexed by '{integer}'`.

### Comparação e trade-offs
- **Decisão de projeto:** A ausência de string dinâmica na ISO 7185 evitava gerência automática de heap em 1970, tornando a representação previsível e sem alocação dinâmica, mas extremamente rígida para manipulação textual (razão pela qual Turbo/Free Pascal introduziram `ShortString`/`AnsiString`). Rust assume o mundo multilíngue moderno e a prevenção de falhas de memória: separa visão emprestada (`&str`) de buffer dono no heap (`String`), garante UTF-8 válido sempre e impede indexação ingênua por inteiro.
- **Consequências:**
  - *Confiabilidade e portabilidade:* Rust elimina erros clássicos de buffer overflow e corrupção de UTF-8 ao fatiar texto no meio de um codepoint.
  - *Facilidade de aprendizado e redigibilidade:* manipular texto em Rust (`String` vs `&str`, `.chars()`, `.to_string()`) é notoriamente mais difícil para iniciantes do que `AnsiString` em Free Pascal (`s[1] := 'a'`, `s + t`), ainda que seja muito mais expressivo e seguro que `packed array` da ISO 7185.
  - **Trade-off:** simplicidade estática sem heap (ISO 7185) / ergonomia de strings mutáveis com 1 byte por caractere (FPC) × segurança de memória, ownership explícito e corretude UTF-8 em tempo de compilação (Rust).

### Referências
- ISO/IEC 7185:1990 — Seção 6.1.7 (*Character-strings*) e 6.4.3.2 (*Array-types*).
- Free Pascal *Reference Guide* — Section 3.2.4 (*String types*: `ShortString`, `AnsiString`). <https://www.freepascal.org/docs.html>
- Klabnik, S.; Nichols, C. *The Rust Programming Language* — Cap. 8.2 (*Storing UTF-8 Encoded Text with Strings*). <https://doc.rust-lang.org/book/ch08-02-strings.html>
- *Rust Compiler Error Index* — `E0277`. <https://doc.rust-lang.org/error_codes/E0277.html>
