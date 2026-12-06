# Recursos Avançados — Pascal × Rust

## 1. Polimorfismo

Polimorfismo é a capacidade de utilizar uma mesma interface ou operação com diferentes tipos, permitindo que cada tipo apresente sua própria implementação.

### Pascal ISO 7185

O Pascal ISO 7185 não possui um sistema nativo de polimorfismo baseado em classes e métodos virtuais como linguagens orientadas a objetos. No exemplo desenvolvido, utilizamos um registro variante (`record`) e uma estrutura `case` para representar círculos e retângulos.

A função `calcularArea` verifica o tipo da figura e executa o cálculo correspondente.

### Rust

Em Rust, utilizamos uma `trait` chamada `Forma`, que define os comportamentos `nome()` e `area()`. As estruturas `Circulo` e `Retangulo` implementam essa trait, fornecendo suas próprias versões dos métodos.

A função `imprimir_area` recebe uma referência do tipo `&dyn Forma`, podendo trabalhar com diferentes figuras sem precisar verificar manualmente qual é o tipo concreto.

### Comparação

Enquanto o exemplo em Pascal depende de uma seleção explícita do tipo da figura, Rust utiliza traits para estabelecer comportamentos compartilhados. Isso facilita a extensão do programa: uma nova figura pode implementar `Forma` sem exigir alterações na função `imprimir_area`.

## 2. Generics

Generics permitem criar funções e estruturas que podem trabalhar com diferentes tipos de dados, evitando a repetição de código.

### Pascal ISO 7185

O Pascal ISO 7185 não possui suporte nativo a funções genéricas. No exemplo, foram necessárias duas funções: `maior_inteiro`, para números inteiros, e `maior_real`, para números reais.

As duas funções realizam a mesma lógica, mas precisam ser implementadas separadamente.

### Rust

Rust oferece suporte a generics. No exemplo, a função `maior<T>` utiliza o tipo genérico `T`, permitindo trabalhar com diferentes tipos que atendam às restrições necessárias.

A trait `PartialOrd` permite comparar os valores, enquanto `Copy` permite copiar o valor retornado.

### Comparação

Pascal exige funções específicas para cada tipo utilizado, enquanto Rust permite reutilizar uma única implementação. Isso reduz a duplicação de código e facilita a manutenção, desde que os tipos utilizados satisfaçam as restrições definidas.

## 3. Sobrecarga de operadores

A sobrecarga de operadores permite definir como operadores existentes, como `+`, devem funcionar com tipos definidos pelo programador.

### Pascal ISO 7185

O Pascal ISO 7185 não permite definir uma nova operação para um operador existente por meio de sobrecarga de operadores.

No exemplo, a soma de dois números complexos é realizada por uma função chamada `somar_complexos`, que soma separadamente as partes reais e imaginárias.

### Rust

Rust permite implementar a sobrecarga de operadores por meio de traits específicas. No exemplo, utilizamos a trait `Add`, implementada para a estrutura `Complexo`.

Assim, podemos utilizar diretamente o operador `+` para somar dois números complexos.

### Comparação

Em Pascal, é necessário chamar uma função específica para realizar a soma. Em Rust, podemos utilizar o próprio operador `+`, tornando a operação mais próxima da notação matemática.

É importante destacar que Rust permite sobrecarga de operadores por meio de traits, mas não permite criar funções comuns com o mesmo nome diferenciadas apenas pelos tipos dos parâmetros.

## 4. Tratamento de erros

O tratamento de erros permite identificar situações em que uma operação não pode ser realizada e definir como o programa deve reagir.

### Pascal ISO 7185

No exemplo, Pascal utiliza uma verificação condicional (`if`) para identificar se o denominador é zero antes de realizar a divisão.

Caso seja zero, o programa exibe uma mensagem de erro. Caso contrário, realiza a operação normalmente.

Essa abordagem representa uma validação manual, não um mecanismo de exceções.

### Rust

Rust utiliza o tipo `Result` para representar operações que podem ter sucesso ou falhar.

No exemplo, a função `dividir` retorna `Ok(valor)` quando a divisão é possível ou `Err(mensagem)` quando o denominador é zero.

A estrutura `match` permite tratar os dois resultados de forma explícita.

### Comparação

No exemplo em Pascal, o programador verifica manualmente a condição antes de executar a operação. Em Rust, o tipo `Result` representa explicitamente o sucesso ou a falha, incentivando o tratamento dos dois casos.

Vale destacar que `Result` não é um mecanismo de exceções: é uma forma de representar erros como valores retornados pela função.

## 5. Resultados dos testes

Os exemplos foram compilados e executados localmente, utilizando os seguintes ambientes:

| Linguagem | Compilador | Configuração |
|---|---|---|
| Pascal | Free Pascal 3.2.2 | Modo ISO (`-Miso`) |
| Rust | Rust 1.100.0 | Edition 2024 |

Os oito programas foram compilados e executados com sucesso. Em cada par, os resultados corresponderam ao comportamento esperado.

| Tema | Resultado observado |
|---|---|
| Polimorfismo | Círculo: 12,57; retângulo: 12,00 |
| Generics | Maior inteiro: 20; maior real: 5,50 |
| Sobrecarga | Resultado: 4 + 6i |
| Tratamento de erros | Mensagem de divisão por zero |

## 6. Considerações finais

Os exemplos mostram diferenças importantes entre as linguagens na implementação de recursos avançados.

Pascal ISO 7185 apresenta soluções mais explícitas e exige, em alguns casos, implementações específicas para cada situação. Rust oferece recursos como traits, generics, sobrecarga de operadores e `Result`, permitindo maior reutilização e representação explícita de comportamentos e possíveis falhas.

Entretanto, isso não significa que uma linguagem seja sempre superior à outra. Pascal apresenta uma estrutura mais simples em determinados exemplos, enquanto Rust oferece mecanismos mais expressivos para lidar com abstrações e reutilização de código.

**Observação:** os exemplos demonstram implementações equivalentes em finalidade, mas não mecanismos internos idênticos. As diferenças entre as linguagens devem ser consideradas na interpretação dos resultados.