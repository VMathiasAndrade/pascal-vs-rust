# Pascal × Rust — Estudo Comparativo de Linguagens de Programação

**Universidade:** Universidade Federal de Viçosa — Campus Florestal  
**Disciplina:** Linguagens de Programação  
**Professor:** Lucas Bragança da Silva  
**Integrantes:** Artur Gil, Leonardo Henrique, Rafaella Pinheiro, Tariky Campos e Vitor Mathias  
**Repositório:** https://github.com/VMathiasAndrade/pascal-vs-rust

---

## Objetivo e motivação

Comparar como Pascal e Rust organizam programas e tratam **legibilidade**, **segurança** e **confiabilidade**. Pascal enfatiza a programação estruturada e a clareza; Rust traz mecanismos de segurança de memória por meio de *ownership* e *borrowing*. O estudo investiga as decisões de projeto de cada linguagem, suas vantagens, desvantagens e *trade-offs*.

### Versões de referência

A padronização definida pelo professor estabelece:

- **Pascal:** Pascal clássico (**ISO 7185**), utilizando o compilador **Free Pascal 3.2.2** no modo ISO (`-Miso`).
- **Rust:** versão **1.99.1**, edição **2024** (Stable).

As versões efetivamente utilizadas em cada experimento estão registradas em `comparacoes/resultados.md`. Eventuais diferenças em relação às versões de referência devem ser consideradas na interpretação dos resultados.

---

## Ambiente e reprodutibilidade

| Item | Versão | Instalação |
|---|---|---|
| Sistema operacional | Registrado individualmente nos experimentos | — |
| Pascal clássico (ISO 7185) | Free Pascal 3.2.2, modo ISO (`-Miso`) | Ubuntu/Mint: `sudo apt install fp-compiler` |
| Rust (Stable) | 1.99.1, edição 2024 | `rustup toolchain install 1.99.1` |
| Dependências | Nenhuma biblioteca externa | Basta `fpc` e `rustc` nas versões utilizadas |

Documentação oficial: [Free Pascal](https://www.freepascal.org/download.html) · [Rust](https://rustup.rs).

### Como executar

Ajuste os caminhos conforme o experimento desejado.

```bash
# Pascal (modo ISO 7185)
fpc -Miso caminho/exemplo.pas
./caminho/exemplo

# Rust (versão de referência)
rustc +1.99.1 --edition 2024 caminho/exemplo.rs
./exemplo
```

Em cada experimento, devem ser registrados o caminho, os comandos de compilação e execução, as versões utilizadas, a saída observada e eventuais erros esperados.

---

## Pesquisa obrigatória: 29 tópicos

| Integrante | Tópicos | Documento |
|---|---|---|
| 1 | 1–10 | [Contexto histórico, paradigmas e tipos](docs/01-contexto-e-tipos.md) |
| 2 | 11–13 | [Ponteiros, memória e segurança](docs/02-memoria-e-seguranca.md) |
| 3 | 14–20 | [Expressões, comandos e funções](docs/03-expressoes-e-funcoes.md) |
| 4 | 21–25 | [Abstração, encapsulamento e módulos](docs/04-abstracao-e-modularizacao.md) |
| 5 | 26–29 | [Polimorfismo, *generics* e erros](docs/05-recursos-avancados.md) |

---

## Códigos e comparações

- [Exemplos em Pascal](pascal/)
- [Exemplos em Rust](rust/)
- [Experimentos equivalentes](comparacoes/exemplos-equivalentes/)
- [Protocolos de experimentos](comparacoes/experimentos/)
- [Resultados dos experimentos](comparacoes/resultados.md)

**Padrão adotado:** comparar os conceitos seguindo a cadeia *mecanismo → decisão de projeto → vantagem → desvantagem → trade-off*, utilizando exemplos equivalentes e registrando os resultados observados.

---

## Síntese e conclusão

- [Três diferenças históricas e seus trade-offs](docs/comparacao-historica.md)
- [Conclusão e respostas obrigatórias](docs/conclusao.md)

---

## Apresentação

O seminário seleciona as comparações mais relevantes do estudo, sem se limitar à apresentação individual dos 29 tópicos. O link do repositório está disponível no slide final da apresentação.

---

## Referências

As [fontes e documentações utilizadas](docs/referencias.md) incluem especificações, manuais e documentações oficiais. As afirmações técnicas devem ser fundamentadas em fontes confiáveis. Ferramentas de IA não são fontes bibliográficas.

---

## Uso de Inteligência Artificial

As ferramentas de IA foram utilizadas como apoio à organização, documentação e revisão do projeto. Seu uso foi registrado de acordo com a participação dos integrantes.

| Ferramenta | Quem usou | Para quê |
|---|---|---|
| ChatGPT | Grupo | Organizar a estrutura inicial do repositório, a divisão de temas e os modelos de documentação |
| Claude (Anthropic) | Rafaella Pinheiro | Revisar e padronizar este README |
| ChatGPT | Vitor Mathias | Implementação dos códigos em ambas as linguagens |



**Execução e verificação:** as compilações e execuções dos programas foram realizadas pelos integrantes do grupo. Os resultados registrados nos experimentos correspondem às saídas documentadas pelos responsáveis.

**Responsabilidade do grupo:** as afirmações técnicas devem ser conferidas na ISO 7185, no manual do Free Pascal e na documentação do Rust (ver [referências](docs/referencias.md)). A IA não é utilizada como fonte bibliográfica.
