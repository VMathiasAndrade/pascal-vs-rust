# Pascal — Expressões, comandos e funções

Responsável: Integrante 3 — tópicos 14–20.

## Experimentos

| Arquivo | Conceito |
|---|---|
| `maior.pas` | expressões aritméticas, relacionais e lógicas; função; condicional; laço `for` |
| `passagem.pas` | passagem por valor e por referência com `var` |
| `funcoes_valores.pas` | ponteiro para função como recurso de Free Pascal |

Os dois primeiros exemplos usam `$mode iso` e mostram a sintaxe compatível com o Pascal clássico. O terceiro usa uma extensão de Free Pascal e é identificado no documento comparativo.

## Executar no PowerShell

Abra o PowerShell na raiz do repositório e execute:

```powershell
Set-Location .\pascal\03-expressoes-e-funcoes

fpc maior.pas
.\maior.exe

fpc passagem.pas
.\passagem.exe

fpc funcoes_valores.pas
.\funcoes_valores.exe

Remove-Item *.o, *.exe -ErrorAction SilentlyContinue
```

É necessário ter o Free Pascal 3.2.2 instalado e `fpc` disponível no `PATH`. Se o PowerShell não reconhecer o comando, adicione ao `PATH` a pasta `bin` da instalação do Free Pascal. O último comando remove os arquivos `.o` e `.exe` gerados.

Comparação completa: [documento dos tópicos 14–20](../../docs/03-expressoes-e-funcoes.md).
