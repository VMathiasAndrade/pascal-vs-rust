# Exemplos equivalentes — Expressões, comandos e funções (Pascal × Rust)

**Tópicos relacionados:** 14–20  
**Responsável:** Integrante 3  
**Fontes:** [programas Pascal](../../pascal/03-expressoes-e-funcoes/) · [programas Rust](../../rust/03-expressoes-e-funcoes/)  
**Comparação conceitual:** [documento dos tópicos 14–20](../../docs/03-expressoes-e-funcoes.md)

## Objetivo e hipótese

Comparar pares de programas que resolvem a mesma tarefa e observar como Pascal e Rust expressam operações, controlam alterações por parâmetros e passam funções para outras funções.

**Hipótese:** para os comportamentos compartilhados, os pares devem produzir os mesmos resultados; as diferenças devem aparecer principalmente na sintaxe e nas garantias do sistema de tipos. O exemplo de funções como valores também demonstra um limite da equivalência: o código Rust usa uma closure que captura o ambiente, recurso que não faz parte do Pascal ISO 7185.

## Ambiente e execução

- **Pascal:** Free Pascal 3.2.2; os exemplos `maior` e `passagem` usam `{$mode iso}`. `funcoes_valores.pas` usa tipos procedurais do Free Pascal, uma extensão ao Pascal ISO 7185.
- **Rust:** `rustc 1.99.1`, edição 2024, toolchain `1.99.1-x86_64-pc-windows-gnu`; compilação local no Windows com GCC/MinGW.

No PowerShell, a partir da raiz do repositório, os comandos usados são:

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

Instruções de instalação e execução também estão nos READMEs de [Pascal](../../pascal/03-expressoes-e-funcoes/README.md) e [Rust](../../rust/03-expressoes-e-funcoes/README.md).

## 1. Expressões, comandos e funções: escolher o maior

**Arquivos:** [`maior.pas`](../../pascal/03-expressoes-e-funcoes/maior.pas) · [`maior.rs`](../../rust/03-expressoes-e-funcoes/maior.rs)

Ambos recebem `14` e `9`, retornam o maior valor por uma função e também calculam expressões aritméticas, relacionais e lógicas e somam os valores de 1 a 3 em um laço. A função Pascal atribui o resultado ao nome `MaiorDeDois`; a função Rust retorna a expressão do ramo escolhido. Rust ainda usa `if` como expressão para produzir `"alto"` ou `"baixo"`.

**Saídas observadas — Pascal:**

```text
maior=14
aritmetica=46
divisao inteira=1
resto=5
relacional= true
logica= true
soma for=6
```

**Saídas observadas — Rust:**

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

Os resultados numéricos e lógicos comuns coincidem. O espaço antes de `true` é formatação do `WriteLn` de booleanos no Pascal; a linha adicional em Rust mostra o valor produzido pelo `if`.

## 2. Passagem por valor e por referência/empréstimo

**Arquivos:** [`passagem.pas`](../../pascal/03-expressoes-e-funcoes/passagem.pas) · [`passagem.rs`](../../rust/03-expressoes-e-funcoes/passagem.rs)

Ambos começam com `Numero = 5`. A primeira chamada recebe um inteiro por valor e altera apenas a cópia local; a segunda altera o valor do chamador. Pascal expressa a segunda forma com `var`; Rust usa uma referência mutável `&mut i32`. Neste exemplo, o inteiro Rust é `Copy`, portanto a passagem por valor copia o número, não transfere ownership.

**Saída observada em ambas as linguagens:**

```text
dentro do valor: 15
apos valor: 5
dentro da referencia: 15
apos referencia: 15
```

A saída igual não significa que os mecanismos sejam idênticos: Rust representa explicitamente o empréstimo mutável e verifica suas regras estaticamente; Pascal permite o parâmetro `var` sem o mesmo modelo de borrowing.

## 3. Funções como valores e closures

**Arquivos:** [`funcoes_valores.pas`](../../pascal/03-expressoes-e-funcoes/funcoes_valores.pas) · [`funcoes_valores.rs`](../../rust/03-expressoes-e-funcoes/funcoes_valores.rs)

Nos dois programas, uma operação que dobra `7` é passada para `Executar`/`executar`, produzindo `14`. Pascal usa um tipo procedural do Free Pascal (`TOperacao`) e passa `@Dobro`. Rust aceita a função nomeada e também usa closures; a closure `triplo` captura `fator`.

**Saída observada — Pascal:**

```text
resultado=14
```

**Saída observada — Rust:**

```text
resultado=14
closure=21
closure condicional=1
```

O caso comum confirma o resultado da operação passada como valor. As linhas extras do Rust demonstram captura de ambiente e uma closure sem argumentos; não têm equivalente direto no exemplo Pascal ISO.

## Comparação e trade-offs

| Aspecto | Pascal | Rust |
|---|---|---|
| Expressões e retorno de função | Operadores como `div` e `mod`; `function` atribui o resultado ao próprio nome. | `/` e `%`; `fn` pode retornar a última expressão sem `;`, e `if` pode produzir um valor. |
| Comandos e laços | Atribuição `:=`, condicionais `if ... then` e blocos `begin/end`. | Atribuição `=`, blocos `{}` e laços como `for`; sintaxe mais uniforme. |
| Parâmetros | Passagem por valor por padrão; `var` permite alterar o argumento original. | Passagem por valor; `&T` e `&mut T` expressam empréstimos compartilhado e exclusivo. |
| Funções como valores | Ponteiro/tipo procedural demonstrado com extensão Free Pascal. | Funções e closures são valores tipados; closures podem capturar o ambiente. |

Pascal explicita categorias como `procedure`/`function` e mantém uma sintaxe estruturada, favorecendo a leitura sequencial. Rust usa regras mais uniformes de expressões e tipos, e verifica empréstimos em compilação; isso aumenta as garantias, mas também a quantidade de conceitos e regras a aprender. O contraste de closures deve ser entendido como comparação entre Rust e uma extensão do Free Pascal, não como recurso do Pascal ISO 7185.

## Limitações

- As saídas foram registradas para o ambiente e as versões indicados; formatação e mensagens podem variar em outras plataformas e versões.
- O par de passagem testa cópia de `i32`, um tipo copiável em Rust. Não demonstra a transferência de ownership de valores não copiáveis.
- O exemplo de funções como valores não é plenamente equivalente: tipos procedurais são extensão do Free Pascal e a closure capturante é específica do exemplo Rust.
- A comparação ilustra casos pequenos e não mede desempenho.
