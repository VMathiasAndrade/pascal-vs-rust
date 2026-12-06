#!/usr/bin/env bash
# Compila e executa todos os exemplos do bloco 01 (contexto, paradigmas, escopo e tipos) e grava as saidas.
# Uso (na raiz de pascal-vs-rust): bash scripts/rodar_01_contexto_tipos.sh
# Requer: Free Pascal (fpc 3.2.2) e Rust (rustc com suporte a --edition=2024)
set -u
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$RAIZ/comparacoes/experimentos/01-contexto-e-tipos"

if [ -f "$HOME/.cargo/env" ]; then
  # shellcheck source=/dev/null
  source "$HOME/.cargo/env"
fi

if ! command -v fpc >/dev/null 2>&1; then
  echo "Erro: compilador 'fpc' nao encontrado." >&2
  exit 1
fi

if ! command -v rustc >/dev/null 2>&1; then
  echo "Erro: compilador 'rustc' nao encontrado no PATH." >&2
  exit 1
fi

mkdir -p "$OUT"

{
  echo "fpc: $(fpc -iV)"
  rustc --version
} > "$OUT/versoes.txt"

# --- PASCAL ---
cd "$RAIZ/pascal/01-contexto-e-tipos" || exit 1

for prog in cadastro_produto escopo tipos_compostos strings_iso; do
  fpc -Miso "${prog}.pas" > "$OUT/pascal_${prog}_compilacao.txt" 2>&1
  "./${prog}" > "$OUT/pascal_${prog}.txt" 2>&1
  echo "exit=$?" >> "$OUT/pascal_${prog}.txt"
done

# Programas que usam extensoes do Free Pascal (modo padrao -Mfpc)
for prog in tipos_e_representacao strings_fpc; do
  fpc "${prog}.pas" > "$OUT/pascal_${prog}_compilacao.txt" 2>&1
  "./${prog}" > "$OUT/pascal_${prog}.txt" 2>&1
  echo "exit=$?" >> "$OUT/pascal_${prog}.txt"
done

# Pascal: erro de tipo esperado (falha ESPERADA)
fpc -Miso erros/erro_tipo.pas > "$OUT/pascal_erro_tipo_compilador.txt" 2>&1
echo "exit=$?" >> "$OUT/pascal_erro_tipo_compilador.txt"

# --- RUST ---
cd "$RAIZ/rust/01-contexto-e-tipos" || exit 1

for prog in cadastro_produto escopo tipos_e_representacao tipos_compostos strings; do
  rustc --edition=2024 "${prog}.rs" -o "${prog}" > "$OUT/rust_${prog}_compilacao.txt" 2>&1
  "./${prog}" > "$OUT/rust_${prog}.txt" 2>&1
  echo "exit=$?" >> "$OUT/rust_${prog}.txt"
done

# Rust: erros de imutabilidade e indexacao de string (falha ESPERADA)
rustc --edition=2024 erros/erro_imutabilidade.rs -o erro_imutabilidade > "$OUT/rust_erro_imutabilidade_compilador.txt" 2>&1
echo "exit=$?" >> "$OUT/rust_erro_imutabilidade_compilador.txt"

rustc --edition=2024 erros/erro_string_indice.rs -o erro_string_indice > "$OUT/rust_erro_string_indice_compilador.txt" 2>&1
echo "exit=$?" >> "$OUT/rust_erro_string_indice_compilador.txt"

# Limpa binarios e artefatos de compilacao gerados
cd "$RAIZ"
find pascal/01-contexto-e-tipos rust/01-contexto-e-tipos -type f \
  ! -name "*.pas" ! -name "*.rs" ! -name "*.md" -delete

echo "Saidas gravadas em $OUT"
