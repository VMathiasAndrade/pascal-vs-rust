# Rust — Expressões, comandos e funções

Responsável: Integrante 3 — tópicos 14–20.

## Experimentos

| Arquivo | Conceito |
|---|---|
| `maior.rs` | expressões aritméticas, relacionais e lógicas; laço `for`; `if` como expressão |
| `passagem.rs` | cópia/movimento por valor e empréstimo mutável por referência |
| `funcoes_valores.rs` | função de primeira classe, função genérica e closure |

Exemplos preparados para Rust edition 2024.

## Executar no PowerShell

Abra o PowerShell na raiz do repositório e execute:

```powershell
Set-Location .\rust\03-expressoes-e-funcoes

rustc +1.99.1-x86_64-pc-windows-gnu --edition 2024 maior.rs -o maior.exe
.\maior.exe

rustc +1.99.1-x86_64-pc-windows-gnu --edition 2024 passagem.rs -o passagem.exe
.\passagem.exe

rustc +1.99.1-x86_64-pc-windows-gnu --edition 2024 funcoes_valores.rs -o funcoes_valores.exe
.\funcoes_valores.exe

Remove-Item *.exe -ErrorAction SilentlyContinue
```

Os comandos usam o Rust 1.99.1 com o toolchain GNU. Para instalá-lo, execute `rustup toolchain install 1.99.1-x86_64-pc-windows-gnu --profile minimal`. Também é necessário ter GCC/MinGW instalado e disponível no `PATH` para a etapa de ligação. O último comando remove os arquivos `.exe` gerados.

Comparação completa: [documento dos tópicos 14–20](../../docs/03-expressoes-e-funcoes.md).
