# Bloco 3 — Expressões, comandos e funções

**Responsável:** Integrante 3. **Tópicos:** 14–20. **Slides:** 6–7.

## Ambiente escolhido

- **Pascal:** referência conceitual ao Pascal clássico definido pela ISO 7185. Experimentos compilados com Free Pascal 3.2.2 em modo compatível por meio de `{$mode iso}`.
- **Rust:** edição 2024 e rustc 1.99.1, testados localmente no Windows com o target GNU (`1.99.1-x86_64-pc-windows-gnu`) e GCC para ligação.

Registros desta execução:

- Free Pascal 3.2.2 produziu executáveis Win32/i386.
- Todos os três exemplos Pascal foram compilados e executados; os três exemplos Rust foram compilados e executados com o toolchain GNU 1.99.1.

É preciso distinguir o Pascal ISO 7185 de recursos posteriores de Object Pascal/Free Pascal. Recursos modernos são apontados como tais.

## Experimentos

- `maior.pas` e `maior.rs`: mesmo problema de seleção do maior valor.
- `passagem.pas` e `passagem.rs`: passagem por valor e por mecanismo por referência/empréstimo.
- `funcoes_valores.pas` e `funcoes_valores.rs`: comparação entre ponteiro para função da implementação Pascal moderna e closures Rust.

### Comandos e resultados

Os comandos abaixo são executados no PowerShell a partir da raiz do repositório. Os pré-requisitos de cada compilador estão nos READMEs das pastas.

```powershell
Set-Location .\pascal\03-expressoes-e-funcoes
fpc maior.pas
.\maior.exe

fpc passagem.pas
.\passagem.exe

fpc funcoes_valores.pas
.\funcoes_valores.exe

Set-Location ..\..\rust\03-expressoes-e-funcoes
rustc +1.99.1-x86_64-pc-windows-gnu --edition 2024 maior.rs -o maior.exe
.\maior.exe

rustc +1.99.1-x86_64-pc-windows-gnu --edition 2024 passagem.rs -o passagem.exe
.\passagem.exe

rustc +1.99.1-x86_64-pc-windows-gnu --edition 2024 funcoes_valores.rs -o funcoes_valores.exe
.\funcoes_valores.exe
```

Saídas registradas para `maior`:

**Pascal**

```text
maior=14
aritmetica=46
divisao inteira=1
resto=5
relacional= true
logica= true
soma for=6
```

**Rust**

```text
maior=14
aritmetica=46
divisao inteira=1
resto=5
relacional=true
logica=true
soma for=6
if como expressao=alto
```

## 14. Expressões

No Pascal clássico, operadores aritméticos como `+`, `-`, `*`, `div` e `mod`; relacionais como `=`, `<>`, `<`, `<=`, `>`, `>=`; e lógicos como `and`, `or` e `not` formam expressões. Em Rust, `+`, `-`, `*`, `/`, `%`, comparações e `&&`, `||`, `!` fazem o mesmo papel, com tipagem estática e inferência de tipos.

O exemplo usa `A + B`, `A div B`/`A / B`, `A mod B`/`A % B`, `A > B` e `and`/`&&`. Pascal usa resultado booleano para expressões relacionais e lógicas. Rust também usa `bool`, mas não aceita automaticamente inteiros como booleanos em estruturas condicionais.

**Decisão e trade-off:** operadores próximos tornam a programação estruturada legível, mas os símbolos de divisão inteira diferem. A tipagem explícita de Rust rejeita combinações que poderiam ocorrer por conversões implícitas em implementações históricas, favorecendo confiabilidade ao custo de conversões mais visíveis.

**Verificação:** os arquivos [`maior.pas`](../pascal/03-expressoes-e-funcoes/maior.pas) e [`maior.rs`](../rust/03-expressoes-e-funcoes/maior.rs) são pequenos casos equivalentes.

**Referências:** ISO 7185 (operadores e expressões); [Free Pascal Reference Guide — Expressions](https://www.freepascal.org/docs-html/current/ref/refch7.html); [Rust Reference — Expressions](https://doc.rust-lang.org/reference/expressions.html); [Rust Reference — Operators](https://doc.rust-lang.org/reference/expressions/operator-expr.html).

## 15. Comandos

Em Pascal, atribuição usa `:=`; no Rust, `=` atribui e `+=` é forma composta. Condicionais usam `if ... then ... else`, delimitados por `begin/end` em blocos; Rust usa `if` seguido de blocos entre `{}` e não exige parênteses obrigatoriamente. Os dois têm laços: Pascal oferece `while`, `repeat` e `for`; Rust oferece `while`, `loop` e `for`.

Os arquivos [`maior.pas`](../pascal/03-expressoes-e-funcoes/maior.pas) e [`maior.rs`](../rust/03-expressoes-e-funcoes/maior.rs) inicializam uma soma e acumulam os valores de 1 a 3 em um `for`, produzindo `soma for=6`. O exemplo mostra a atribuição em cada linguagem e permite comparar a sintaxe do laço. O Rust também usa um `if` como expressão, exibido separadamente na saída.

**Decisão e trade-off:** a separação visual em palavras-chave e `begin/end` mantém uma leitura próxima da linguagem natural. A sintaxe de chaves de Rust é mais compacta e uniforme, mas pode exigir mais familiaridade da pessoa iniciante.

**Referências:** [Free Pascal Reference Guide — Statements](https://www.freepascal.org/docs-html/current/ref/refch10.html); [Rust Reference — Statements and expressions](https://doc.rust-lang.org/reference/statements.html); [The Rust Reference — `for`, `while` and `loop`](https://doc.rust-lang.org/reference/expressions/loop-expr.html).

## 16. Expressões × comandos

No Pascal clássico, `if`, blocos e atribuições são comandos; não produzem um valor diretamente para uma expressão. Um bloco não pode substituir uma expressão inteira, e o valor de uma função é definido por atribuição ao nome da função ou por uma forma específica da implementação. Em Rust, boa parte da linguagem usa a distinção: uma expressão retorna um valor, enquanto uma instrução termina em `;`; `if`, blocos e `match` podem produzir valores.

No exemplo, o Pascal atribui o resultado dentro dos ramos da função `MaiorDeDois`. Rust escreve `let limite = if resultado > 10 { "alto" } else { "baixo" };`: o próprio `if` entrega o texto. Essa diferença reduz variáveis intermediárias em Rust e favorece escrita funcional, mas exige atenção ao `;`, pois ele transforma a expressão em instrução e faz o bloco devolver `()`.

**Decisão e trade-off:** Pascal mantém uma separação didática entre comando e valor, favorecendo previsibilidade; Rust combina expressões e comandos em uma regra mais ortogonal, mas a concisão pode ser menos óbvia no início.

**Referências:** [Free Pascal Reference Guide — Statements](https://www.freepascal.org/docs-html/current/ref/refch10.html); [Rust Reference — Statements and expressions](https://doc.rust-lang.org/reference/statements.html).

## 17. Subprogramas

Pascal separa `procedure`, que realiza ações sem valor retornado, de `function`, que devolve valor. O nome da função recebe o resultado em uma atribuição no corpo; a implementação moderna também oferece `exit(...)` como extensão. Rust usa `fn` para ambos os casos: um `fn` sem tipo explícito de retorno equivale a `()` e um tipo após `->` identifica o valor retornado.

No problema do maior, o Pascal define `MaiorDeDois` com retorno `Integer`, enquanto Rust define `fn maior(...) -> i32`. Em Rust, a última expressão sem `;` é o valor da função; em Pascal, `MaiorDeDois := ...` representa a atribuição ao resultado.

**Decisão e trade-off:** a distinção Pascal é explícita e adequada ao estilo estruturado. Uma função única em Rust reduz duas categorias sintáticas, melhora uniformidade e permite que blocos encadeados devolvam valores, ao custo de exigir atenção às regras de expressão e `return`.

**Referências:** [Free Pascal Reference Guide — Procedures and functions](https://www.freepascal.org/docs-html/current/ref/refch13.html); [The Rust Reference — Functions](https://doc.rust-lang.org/reference/items/functions.html).

## 18. Parâmetros

Pascal declara parâmetros formais na assinatura e realiza a correspondência com parâmetros reais principalmente por posição. A ISO 7185 não prevê argumentos nomeados nem valores default. Algumas extensões modernas podem oferecer recursos opcionais, mas eles não fazem parte do núcleo clássico que estamos comparando.

Rust também usa correspondência posicional. Não existem argumentos nomeados ou parâmetros default na declaração de uma `fn`; uma API pode simular opções por tipos como `Option<T>`, builders ou variáveis internas. O nome do parâmetro pertence ao corpo da função, não é parte da chamada do cliente.

**Decisão e trade-off:** a ausência de nomes na chamada torna o modelo Pascal simples e previsível, mas torna chamadas com muitos argumentos menos legíveis. Rust preserva esse núcleo posicional e oferece abstrações distintas em vez de valores default, evitando ambiguidade e mantendo tipos conhecidos em compilação.

**Referências:** [ISO 7185](https://www.open-std.org/jtc1/sc22/docs/); [Free Pascal Reference Guide — Parameter lists](https://www.freepascal.org/docs-html/current/ref/refch13.html#x199-21900013.2); [The Rust Reference — Function parameters](https://doc.rust-lang.org/reference/items/functions.html).

## 19. Passagem de parâmetros

No Pascal clássico, passagem por valor é a forma padrão: o parâmetro recebe uma cópia correspondente ao escopo. `var` habilita acesso por referência, permitindo leitura e alteração da variável real. O momento é no início da chamada e não existe a semântica unificada de ownership do Rust.

Rust passa dados por valor por padrão. Isso pode ser uma cópia em tipos simples ou uma transferência de ownership em tipos não copiáveis. `&T` realiza empréstimo compartilhado e `&mut T` realiza empréstimo exclusivo mutável. O compilador impede uso simultâneo incompatível e define a duração do empréstimo estaticamente.

[`passagem.pas`](../pascal/03-expressoes-e-funcoes/passagem.pas) mostra que `SomarValor` não altera `Numero`, mas `SomarReferencia(var Numero)` altera. [`passagem.rs`](../rust/03-expressoes-e-funcoes/passagem.rs) mostra cópia de `i32` em `somar_por_valor` e empréstimo mutável em `somar_por_referencia`.

**Decisão e trade-off:** Pascal oferece controle direto simples, mas o compilador não impõe regras avançadas sobre referências. Rust é mais restritivo e mais complexo de aprender, porém detecta antes da execução aliasing mutável e problemas de ownership.

**Saídas observadas:**

Pascal:

```text
dentro do valor: 15
apos valor: 5
dentro da referencia: 15
apos referencia: 15
```

Rust:

```text
dentro do valor: 15
apos valor: 5
dentro da referencia: 15
apos referencia: 15
```

**Referências:** [Free Pascal Reference Guide — Parameter lists](https://www.freepascal.org/docs-html/current/ref/refch13.html); [Rust Reference — Patterns](https://doc.rust-lang.org/reference/patterns.html); [Rust Reference — `&` and `&mut` types](https://doc.rust-lang.org/reference/types/pointer.html).

## 20. Funções como valores

O Pascal clássico não trata funções e procedimentos como valores da mesma forma que Rust. Free Pascal oferece ponteiros/procedurais e tipos de procedimento como extensão moderna; [`funcoes_valores.pas`](../pascal/03-expressoes-e-funcoes/funcoes_valores.pas) usa `TOperacao = function(A: Integer): Integer` e `@Dobro`. Suas extensões podem admitir tipos adicionais como `reference to`, mas isso não é parte da ISO 7185.

Em Rust, funções são itens e podem ser passadas como valores, além de closures serem valores que podem capturar o ambiente. O exemplo usa `executar<F>` limitado por `F: Fn(i32) -> i32`, uma função nomeada `dobro` e uma closure que lê `fator`.

**Decisão e trade-off:** Pascal mantém o modelo clássico simples e Free Pascal adiciona callbacks compatíveis com dialetos modernos, mas com regras próprias de implementação. Rust integra funções e closures ao sistema de tipos por traits `Fn`, `FnMut` e `FnOnce`, oferecendo mais expressividade e composição, com mais conceitos e possibilidades de diagnóstico.

**Ausência no clássico:** não deve ser citado como recurso ISO 7185.

Saídas observadas:

**Pascal**

```text
resultado=14
```

**Rust**

```text
resultado=14
closure=21
closure condicional=1
```

**Referências:** [Free Pascal Reference Guide — Procedural types](https://www.freepascal.org/docs-html/current/ref/refch14.html); [Rust Reference — Types and function item types](https://doc.rust-lang.org/reference/types/function-item.html); [Rust Book — Closures](https://doc.rust-lang.org/book/ch13-01-closures.html).
