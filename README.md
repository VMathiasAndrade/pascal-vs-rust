# Pascal × Rust — Estudo Comparativo de Linguagens de Programação

**Universidade:** Universidade Federal de Viçosa — Campus Florestal
**Disciplina:** Linguagens de Programação
**Professor:** Lucas Bragança da Silva
**Integrantes:** Artur Gil, Leonardo Henrique, Rafaella Pinheiro, Tariky Campos e Vitor Mathias
**Repositório:** https://github.com/VMathiasAndrade/pascal-vs-rust

---

## Objetivo e motivação

Comparar como Pascal e Rust organizam programas e tratam **legibilidade**, **segurança** e **confiabilidade**. Pascal enfatiza programação estruturada e clareza; Rust traz verificação de memória por *ownership* e *borrowing*. O estudo investiga as decisões de projeto de cada linguagem, suas vantagens, desvantagens e *trade-offs*.

**Versões analisadas**

Padronização definida pelo professor, a ser usada em todos os experimentos:

- **Pascal:** Pascal clássico (**ISO 7185**), utilizando o compilador **Free Pascal 3.2.2** no modo ISO (`-Miso`).
- **Rust:** versão **1.99.1**, edição **2024** (Stable).

---

## Ambiente e reprodutibilidade

| Item | Versão | Instalação |
|---|---|---|
| Sistema operacional | Cada integrante registra o seu no experimento no md referente a sua implementação | — |
| Pascal clássico (ISO 7185) | Free Pascal 3.2.2, modo ISO (`-Miso`) | Ubuntu/Mint: `sudo apt install fp-compiler` · https://www.freepascal.org/download.html |
| Rust (Stable) | 1.99.1, edição 2024 | `rustup toolchain install 1.99.1 && rustup default 1.99.1` · https://rustup.rs |
| Dependências | Nenhuma biblioteca externa | Basta `fpc` e `rustc` nas versões acima |

**Como executar** (ajustar ao caminho real de cada experimento):

````bash
# Pascal (modo ISO 7185)
fpc -Miso caminho/exemplo.pas && ./caminho/exemplo

# Rust
rustc --edition 2024 caminho/exemplo.rs && ./exemplo
# ou, em projeto cargo:
cargo run
````

Em cada experimento, está documentado: caminho, comandos reais de compilação e execução, versões, saída observada e eventuais erros esperados.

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
- [Resultados](comparacoes/resultados.md)

**Padrão adotado:** para cada conceito, comparar Pascal e Rust seguindo a cadeia *mecanismo → decisão de projeto → vantagem → desvantagem → trade-off*. Usar exemplos equivalentes e registrar resultados reais.

---

## Síntese e conclusão

- [Três diferenças históricas e trade-offs](docs/comparacao-historica.md)
- [Conclusão e respostas obrigatórias](docs/conclusao.md)
- [Roteiro oral de 20 minutos](docs/roteiro-apresentacao.md)

---

## Apresentação

O seminário deve selecionar comparações relevantes, e não recitar os 29 tópicos. Link deste repositorio está no slide final do tabalho
---

## Referências

[Fontes e documentação](docs/referencias.md). Cada afirmação técnica deve ser verificada em especificação, manual ou documentação confiável. Ferramentas de IA não são fonte bibliográfica.

---

## Uso de Inteligência Artificial

Declaração feita com transparência sobre o que foi gerado com apoio de IA e o que foi verificado pelo grupo.

| Ferramenta | Quem usou | Para quê |
|---|---|---|
| ChatGPT | Grupo | Organizar a estrutura inicial do repositório, a divisão de temas e os modelos de documentação |
| Claude (Anthropic) | Rafaella Pinheiro | Revisar e padronizar este README;|

**O que a IA não fez:** nenhum compilador foi executado pela IA. Todas as saídas registradas em `comparacoes/experimentos/02-memoria-e-seguranca/` vieram da execução real dos programas na maquinas.

**O que o grupo verificou:** as afirmações técnicas devem ser conferidas na ISO 7185, no manual do Free Pascal e na documentação do Rust (ver [referências](docs/referencias.md)); a IA não é fonte bibliográfica. 

---

## Checklist

- [x] Escolher a versão/dialeto Pascal e registrar ambiente
- [ ] Documentar os 29 tópicos das duas linguagens
- [ ] Comparar pelo menos 3 propriedades desejáveis
- [ ] Incluir exemplos e experimentos reproduzíveis, quando aplicável
- [ ] Relacionar mecanismo → decisão → vantagem → desvantagem → trade-off
- [ ] Discutir ao menos 3 diferenças históricas com trade-offs
- [ ] Preencher conclusão obrigatória, referências e uso de IA
- [x] Incluir o link do repositório nos slides
- [ ] Publicar o PDF no PVANet/Moodle
````
````

No final há um bloco de código fechado a mais por causa da formatação desta mensagem. Ao copiar, pare no último item do checklist e não inclua as crases.
