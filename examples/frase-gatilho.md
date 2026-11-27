# Exemplo: sem barra, só a reação

Nada de comando. A pessoa respondeu só "hã?" depois de uma resposta técnica, e a skill entrou sozinha, reexplicando a resposta anterior.

## Resposta anterior do assistente

> O build falhou porque a variável de ambiente `NEXT_PUBLIC_API_URL` não está definida no ambiente de Preview da Vercel. Ela existe só em Production, então qualquer deploy de branch roda sem ela e o `fetch` em `src/lib/api.ts` recebe `undefined`.

## Pessoa

> hã?

## Depois

> Ok, mais simples: o site precisa de um endereço pra buscar os dados, e esse endereço fica guardado numa configuração chamada `NEXT_PUBLIC_API_URL`. Na Vercel, essa configuração só existe na versão oficial do site (Production), e não na versão de teste (Preview). Aí toda vez que sobe uma versão de teste, o código em `src/lib/api.ts` vai buscar os dados sem saber onde, porque o endereço chega vazio (`undefined`). Por isso o build falha.

## Quando NÃO entra sozinha

- "não entendi por que o build falhou": tem uma pergunta nova junto, então a tarefa é responder.
- "detalha", "explica melhor", "modo completo": pedem a versão longa, não a simples.
