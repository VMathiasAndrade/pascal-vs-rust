# Pascal — Contexto histórico, paradigmas e tipos

**Responsável:** Integrante 1 — Artur Gil.  
**Documentação completa (tópicos 1–10):** [`docs/01-contexto-e-tipos.md`](../../docs/01-contexto-e-tipos.md)  
**Saídas verificadas:** [`comparacoes/experimentos/01-contexto-e-tipos/`](../../comparacoes/experimentos/01-contexto-e-tipos/)

## Arquivos e modos de compilação

| Arquivo | Tópicos | Dialeto / Modo | Propósito |
|---|---|---|---|
| `cadastro_produto.pas` | 4, 5, 7, 9 | ISO 7185 (`fpc -Miso`) | Exemplo equivalente ao Rust: tipos primitivos, `const`, `record`, função e cálculo com desconto. |
| `escopo.pas` | 5, 6 | ISO 7185 (`fpc -Miso`) | Demonstração de escopo léxico (estático), sombreamento por variáveis locais e subprogramas aninhados. |
| `tipos_compostos.pas` | 9 | ISO 7185 (`fpc -Miso`) | Comparação de `array [1..4]`, `record` variante e `set of` nativo. |
| `strings_iso.pas` | 10 | ISO 7185 (`fpc -Miso`) | Strings no Pascal clássico com `packed array [1..10] of char` (tamanho fixo em compilação). |
| `tipos_e_representacao.pas` | 7, 8 | Free Pascal (`fpc`) | Subfaixa (`0..10`), `MaxInt`, `Ord` e inspeção de representação (`SizeOf`, `Low`, `High`). |
| `strings_fpc.pas` | 10 | Free Pascal (`fpc`) | Extensões modernas ausentes na ISO 7185: `ShortString` (255 bytes) e `AnsiString` (heap/COW). |
| `erros/erro_tipo.pas` | 4, 7 | ISO 7185 (`fpc -Miso`) | **Inválido de propósito:** tentativa de atribuir `real` a `integer` sem conversão (`trunc`/`round`). |

## Como compilar e executar

Na raiz do repositório (Linux/WSL com Free Pascal 3.2.2):

```bash
bash scripts/rodar_01_contexto_tipos.sh
```

Ou manualmente dentro de `pascal/01-contexto-e-tipos/`:

```bash
# Programas estritamente compatíveis com a norma ISO 7185
fpc -Miso cadastro_produto.pas && ./cadastro_produto
fpc -Miso escopo.pas && ./escopo
fpc -Miso tipos_compostos.pas && ./tipos_compostos
fpc -Miso strings_iso.pas && ./strings_iso

# Programas que utilizam extensões do Free Pascal 3.2.2 (modo padrão)
fpc tipos_e_representacao.pas && ./tipos_e_representacao
fpc strings_fpc.pas && ./strings_fpc

# Falha de compilação esperada (tipagem forte)
fpc -Miso erros/erro_tipo.pas
```

## Resultados verificados (`fpc 3.2.2+dfsg-49`, Ubuntu/WSL x86_64)

- Todos os 6 programas válidos compilaram e executaram com `exit=0`.
- `erros/erro_tipo.pas` foi rejeitado em compilação com `Error: Incompatible types: got "Real" expected "LongInt"` (`exit=1`).
- **Observação empírica de implementação:** no modo padrão do Free Pascal, `SizeOf(integer)` retornou `2 bytes` (`-32768 .. 32767`, herança de compatibilidade com Turbo Pascal 16 bits), enquanto `LongInt` ocupa `4 bytes` e `Int64` ocupa `8 bytes`.
