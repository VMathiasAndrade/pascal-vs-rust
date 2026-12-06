#!/usr/bin/env bash
# Compila e executa todos os exemplos do topico 02 (memoria) e grava as saidas.
# Uso (na raiz do repositorio): bash scripts/rodar_02_memoria.sh
# Padrao do professor: Pascal ISO 7185 (Free Pascal 3.2.2, modo -Miso);
# Rust 1.99.1, edicao 2024 (Stable).
# Requer: Free Pascal (fpc) e Rust (rustc)
set -u
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$RAIZ/comparacoes/experimentos/02-memoria-e-seguranca"
mkdir -p "$OUT"

# Trava de versao: com outra versao, os resultados nao valem para o trabalho.
if [ "$(fpc -iV)" != "3.2.2" ]; then echo "ERRO: fpc deve ser 3.2.2 (atual: $(fpc -iV))"; exit 1; fi
if ! rustc --version | grep -q '^rustc 1\.99\.1 '; then echo "ERRO: rustc deve ser 1.99.1 (atual: $(rustc --version))"; exit 1; fi
{ echo "fpc: $(fpc -iV) (modo -Miso)"; rustc --version; echo "edicao Rust: 2024"; } > "$OUT/versoes.txt"

cd "$RAIZ/pascal/02-memoria-e-seguranca" || exit 1
for f in lista_dinamica variaveis_constantes ponteiro_pendente; do
  rm -f "$f"; fpc -Miso "$f.pas" > "$OUT/pascal_${f}_compilacao.txt" 2>&1; ./"$f" > "$OUT/pascal_$f.txt" 2>&1; echo "exit=$?" >> "$OUT/pascal_$f.txt"
done
rm -f vazamento; fpc -Miso -gh vazamento.pas > "$OUT/pascal_vazamento_compilacao.txt" 2>&1; ./vazamento > "$OUT/pascal_vazamento_heaptrc.txt" 2>&1; echo "exit=$?" >> "$OUT/pascal_vazamento_heaptrc.txt"

cd "$RAIZ/rust/02-memoria-e-seguranca" || exit 1
for f in lista_dinamica variaveis_constantes; do
  rm -f "$f"; rustc --edition 2024 "$f.rs" > "$OUT/rust_${f}_compilacao.txt" 2>&1 && { ./"$f" > "$OUT/rust_$f.txt" 2>&1; echo "exit=$?" >> "$OUT/rust_$f.txt"; }
done
cd erros || exit 1
for f in erro_move erro_borrow; do
  rustc --edition 2024 "$f.rs" > "$OUT/rust_${f}_erro_compilador.txt" 2>&1   # falha ESPERADA
done

# limpa binarios e objetos gerados
cd "$RAIZ"
find pascal/02-memoria-e-seguranca rust/02-memoria-e-seguranca -type f ! -name "*.pas" ! -name "*.rs" ! -name "*.md" -delete
echo "Saidas gravadas em $OUT"