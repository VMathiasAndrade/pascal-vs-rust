# Recursos Avançados — Rust

Esta pasta contém os exemplos desenvolvidos para os tópicos de recursos avançados da comparação entre Pascal ISO 7185 e Rust.

## Exemplos implementados

| Arquivo | Tema | Descrição |
|---|---|---|
| `polimorfismo.rs` | Polimorfismo | Uso de traits para definir comportamentos compartilhados por diferentes tipos de figuras geométricas. |
| `genericos.rs` | Generics | Uso de uma função genérica para comparar valores de diferentes tipos. |
| `sobrecarga.rs` | Sobrecarga | Implementação da trait `Add` para permitir a soma de números complexos com o operador `+`. |
| `erros.rs` | Tratamento de erros | Uso de `Result`, `Ok`, `Err` e `match` para representar e tratar possíveis falhas. |

## Compilação

Os programas foram compilados utilizando Rust 1.100.0, com a edição 2024:

```powershell
rustc --edition=2024 polimorfismo.rs -o polimorfismo.exe
rustc --edition=2024 genericos.rs -o genericos.exe
rustc --edition=2024 sobrecarga.rs -o sobrecarga.exe
rustc --edition=2024 erros.rs -o erros.exe
```

## Verificação

Os quatro programas foram compilados e executados localmente com sucesso.

Os resultados obtidos foram compatíveis com os resultados esperados para cada exemplo.