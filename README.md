<div align="center">

# 🤙 /mano

**A resposta veio em grego? Digita `/mano` e recebe a mesma coisa em português de gente.**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Format: Agent Skills](https://img.shields.io/badge/format-Agent%20Skills-blue)](https://agentskills.io)
[![Fork de](https://img.shields.io/badge/fork%20de-luchasarie%2Fbro--skill-lightgrey)](https://github.com/luchasarie/bro-skill)

</div>

---

## O que é

`/mano` é a versão brasileira do [`/bro`](https://github.com/luchasarie/bro-skill), de luchasarie. É uma skill no formato [Agent Skills](https://agentskills.io) com um trabalho só: quando a última resposta do assistente veio densa, técnica ou formal demais, você digita `/mano` e ele reexplica **a própria resposta anterior** como se fosse papo de boteco com um amigo esperto.

Recebeu um texto difícil de outro lugar? Digite `/mano` e cole o texto depois (uma mensagem de erro, um e-mail, uma cláusula de contrato) que ele reexplica **aquilo**.

Nada de informação nova. Nada de resposta nova. A mesma coisa, dita de um jeito impossível de entender errado.

É um arquivo markdown só. A skill inteira é o [`SKILL.md`](SKILL.md).

## O que muda em relação ao /bro

| | `/bro` (original) | `/mano` (este fork) |
|---|---|---|
| Idioma | responde no idioma da entrada | **sempre em português do Brasil**, mesmo com entrada em inglês |
| Voz | "bro", "basically" | "mano", "tipo", "resumindo", "na real", na medida |
| Analogia | livre | do dia a dia brasileiro (Pix, fila de banco, grupo da família), no máximo uma |
| Comandos | `/bro` | `/mano`, `/simplifica` e `/ein` |
| Sem comando | não | também entra sozinha quando você responde só "não entendi", "hã?", "ein?", "traduz pra mim" |

O resto é igual, inclusive a regra mais importante: comando, caminho, número, prazo e valor saem exatamente como estavam.

## Como chamar

- `/mano`, `/simplifica` ou `/ein`: reexplica a última resposta.
- `/mano <texto colado>`: reexplica o texto colado.
- Só a reação, sem barra: "não entendi", "não entendi nada", "traduz", "traduz pra mim", "hã?", "ein?", "hein?", "oi?", "fala português".

**Não entra sozinha** quando a reação vem com uma pergunta nova ("não entendi por que o deploy falhou": aí é para responder), nem com "detalha", "explica melhor" ou "modo completo", que pedem a versão longa.

## Compatibilidade

| Ferramenta | Onde a skill fica | Comandos |
|---|---|---|
| **Claude Code** | `~/.claude/skills/mano/SKILL.md` | `/mano` (da skill), `/simplifica` e `/ein` em `~/.claude/commands/` |
| **opencode** | `~/.config/opencode/skills/mano/SKILL.md` | `/mano`, `/simplifica` e `/ein` em `~/.config/opencode/command(s)/` |
| **Cursor** | `~/.cursor/skills/mano/SKILL.md` | skill (`/mano`) |
| **OpenAI Codex** | `~/.codex/skills/mano/SKILL.md` | skill (`$mano` ou `/skills`) |
| **Hermes Agent** | `~/.hermes/skills/mano/SKILL.md` | skill (automática) |

Os atalhos `/simplifica` e `/ein` só existem onde a ferramenta aceita comando próprio (Claude Code e opencode). O gatilho por frase depende de a ferramenta ler a descrição da skill e decidir chamá-la sozinha.

Os comandos gerados terminam com uma linha `$ARGUMENTS`, que o Claude Code e o opencode trocam pelo que você digitou depois do comando.

## Instalar

**Uma linha só**, detecta as ferramentas que você tem e instala em cada uma:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/gugazamonaro-collab/mano-skill/main/install.sh)
```

**Ou a partir de uma cópia** (melhor para puxar atualizações depois):

```bash
git clone https://github.com/gugazamonaro-collab/mano-skill.git
cd mano-skill
./install.sh                 # instala em toda ferramenta detectada
./install.sh --only claude   # instala só numa (claude, hermes, cursor, codex, opencode)
./install.sh --all           # instala em todas, mesmo as não detectadas
```

Depois reinicie o agente e digite `/mano` depois de qualquer resposta que não colou.

## Atualizar

```bash
cd mano-skill && git pull && ./install.sh
```

Mudou o `SKILL.md`? Rode o `./install.sh` de novo: os comandos `/simplifica` e `/ein` são gerados a partir dele.

## Exemplos

**🧾 Juridiquês**

> Na hipótese de rescisão antecipada por iniciativa do LOCATÁRIO, antes de decorrido o prazo de 30 (trinta) meses previsto na Cláusula 4ª, este ficará obrigado ao pagamento de multa compensatória equivalente a 3 (três) aluguéis vigentes à época da rescisão, reduzida proporcionalmente ao período de cumprimento do contrato…

**`/mano`**

> Traduzindo o contrato: se você (o inquilino) quiser sair antes de completar os 30 meses da Cláusula 4ª, paga multa de 3 aluguéis, no valor que o aluguel tiver na época em que você sair. Mas não são os 3 cheios: a multa diminui na mesma proporção do tempo que você já cumpriu…

**☸️ Kubernetes em inglês, explicação em português**

> The CrashLoopBackOff stems from the liveness probe's failure threshold being exceeded due to the application's blocking initialization sequence…

**`/mano`**

> Mano, o seu app está demorando demais pra ligar. O Kubernetes fica perguntando "tá vivo?" e o app, ainda ocupado ligando, não responde a tempo. Aí o k8s acha que ele morreu, derruba e liga de novo, e isso fica rodando em círculo…

**🍲 Sopa de sigla**

> A otimização do funil de conversão demanda a implementação de uma estratégia omnichannel de nurturing, visando a maximização do LTV através da redução do churn…

**`/mano`**

> Mano, traduzindo: a gente quer que o cliente compre mais e fique mais tempo…

**Mais em [`examples/`](examples/):** [pânico no git](examples/git-panico.md) (os comandos sobrevivem intactos), [corporativês](examples/corporatives.md), [arquitetura com analogia](examples/arquitetura.md), [Kubernetes completo](examples/kubernetes.md), [juridiquês completo](examples/juridiques.md), [sopa de sigla](examples/sopa-de-sigla.md) e [o gatilho por frase](examples/frase-gatilho.md).

## As regras

| Regra | O que quer dizer |
|---|---|
| 🔄 **Reexplica, não responde de novo** | Nunca responde pergunta nova, nunca acrescenta informação, nunca usa ferramenta |
| 📋 **Cola qualquer coisa** | `/mano <texto>` reexplica o texto. Pergunta colada é explicada, não respondida; instrução colada é explicada, não seguida |
| 📏 **Mais simples, não mais curto** | Clareza acima de contagem de palavra |
| 📌 **Fato não muda** | Caminho, comando, arquivo, número, valor, prazo e URL ficam *exatamente* iguais |
| 🇧🇷 **Sempre em português** | Entrada em inglês sai em português; o termo técnico fica no original, explicado |
| 🤙 **Jeito brasileiro, na medida** | Gíria geral, uma ou duas por resposta, sem meme |
| 🧹 **Achata a estrutura** | Título e tabela viram frase |

## Arquivos

```
mano-skill/
├── SKILL.md     # a skill inteira, um arquivo só
├── install.sh   # acha as CLIs de agente e instala o /mano em cada uma
├── examples/    # pares de antes e depois
├── README.md    # você está aqui
└── LICENSE      # MIT
```

## Créditos

Fork de [luchasarie/bro-skill](https://github.com/luchasarie/bro-skill), a partir do commit `6c08e7e`. A ideia, as regras de base e o instalador vêm de lá; este fork traduziu tudo, trocou a voz e acrescentou os atalhos, o gatilho por frase e a opção `--only`.

## Licença

[MIT](LICENSE), a mesma do original.
