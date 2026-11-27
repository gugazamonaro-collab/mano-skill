# Exemplo: arquitetura de software (com analogia)

Uma analogia só, e fiel ao original: duplicar ou perder dado no meio de uma troca de sistema.

## Antes

> The refactor introduces an idempotent reconciliation layer atop the event-sourced aggregate, thereby mitigating dual-write anomalies during the migration window while preserving backward compatibility with the legacy projection contract.

## `/mano`

## Depois

> Resumindo: botaram uma camada de segurança que garante que o dado velho e o novo não fiquem diferentes um do outro enquanto a troca de sistema acontece. É tipo trocar de celular com o WhatsApp aberto nos dois ao mesmo tempo: alguém fica conferindo que nenhuma mensagem apareceu duplicada nem ficou só num dos aparelhos. E nada quebra pra quem ainda usa o sistema antigo. É só isso.
