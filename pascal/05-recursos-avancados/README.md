# Recursos Avançados — Pascal

Esta pasta contém os exemplos desenvolvidos para os tópicos de recursos avançados da comparação entre Pascal ISO 7185 e Rust.

## Exemplos implementados

| Arquivo | Tema | Descrição |
|---|---|---|
| `polimorfismo.pas` | Polimorfismo | Representação de diferentes figuras geométricas usando registros variantes e seleção por tipo. |
| `generico.pas` | Generics | Comparação de valores inteiros e reais por meio de funções específicas. |
| `sobrecarga.pas` | Sobrecarga | Soma de números complexos por meio de uma função própria. |
| `erros.pas` | Tratamento de erros | Verificação manual de divisão por zero antes da operação. |

## Compilação

Os programas foram compilados utilizando Free Pascal 3.2.2, no modo ISO:

```powershell
fpc -Miso polimorfismo.pas
fpc -Miso generico.pas
fpc -Miso sobrecarga.pas
fpc -Miso erros.pas
```

## Verificação

Os quatro programas foram compilados e executados localmente com sucesso.

Os resultados obtidos foram compatíveis com os resultados esperados para cada exemplo.

## Observação

Os exemplos demonstram recursos disponíveis ou alternativas de implementação no Pascal ISO 7185. A ausência de recursos nativos, como generics e sobrecarga de operadores, é evidenciada por soluções alternativas que exigem implementação explícita.