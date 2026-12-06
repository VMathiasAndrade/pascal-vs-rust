# Exemplos Equivalentes — Recursos Avançados

Este documento reúne os exemplos desenvolvidos pelo Integrante 5 para comparar recursos avançados de Pascal ISO 7185 e Rust.

Os códigos completos estão disponíveis nas pastas originais de cada linguagem.

## 1. Polimorfismo

**Problema:** calcular a área de diferentes figuras geométricas utilizando uma operação comum.

- Pascal: [`polimorfismo.pas`](../../pascal/05-recursos-avancados/polimorfismo.pas)
- Rust: [`polimorfismo.rs`](../../rust/05-recursos-avancados/polimorfismo.rs)

**Diferença observada:** Pascal utiliza registros variantes e seleção condicional por tipo. Rust utiliza uma trait para definir comportamentos compartilhados entre diferentes estruturas.

## 2. Generics

**Problema:** identificar o maior valor entre dois números, tanto inteiros quanto reais.

- Pascal: [`generico.pas`](../../pascal/05-recursos-avancados/generico.pas)
- Rust: [`genericos.rs`](../../rust/05-recursos-avancados/genericos.rs)

**Diferença observada:** Pascal utiliza funções específicas para cada tipo. Rust utiliza uma única função genérica, com restrições que permitem a comparação dos valores.

## 3. Sobrecarga de operadores

**Problema:** somar dois números complexos.

- Pascal: [`sobrecarga.pas`](../../pascal/05-recursos-avancados/sobrecarga.pas)
- Rust: [`sobrecarga.rs`](../../rust/05-recursos-avancados/sobrecarga.rs)

**Diferença observada:** Pascal utiliza uma função específica para realizar a soma. Rust implementa a trait `Add`, permitindo utilizar o operador `+` com a estrutura `Complexo`.

## 4. Tratamento de erros

**Problema:** impedir uma divisão por zero e informar quando a operação não pode ser realizada.

- Pascal: [`erros.pas`](../../pascal/05-recursos-avancados/erros.pas)
- Rust: [`erros.rs`](../../rust/05-recursos-avancados/erros.rs)

**Diferença observada:** Pascal utiliza uma verificação condicional antes da divisão. Rust utiliza `Result` para representar explicitamente o sucesso ou a falha da operação.

## 5. Verificação

Os oito arquivos foram compilados e executados localmente. Os resultados observados foram compatíveis com os resultados esperados para os quatro problemas apresentados.