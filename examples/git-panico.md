# Exemplo: pânico no git (inglês entra, português sai)

Repare em duas regras ao mesmo tempo: a resposta sai em português mesmo com a entrada em inglês, e todo comando continua exatamente igual. Só a explicação em volta muda.

## Antes

> The divergence between your local branch and its upstream counterpart necessitates a non-fast-forward reconciliation. You may either integrate via `git pull --rebase origin main`, which replays your local commits atop the remote tip to maintain a linear history, or perform a merge via `git pull origin main`, which preserves the bifurcated topology at the cost of a merge commit. Under no circumstances should you execute `git push --force` without first ascertaining that no collaborators have based work on the published history.

## `/mano`

## Depois

> Beleza, traduzindo: alguém mandou commits pro `main` enquanto você trabalhava, e agora o git não aceita o seu push porque as duas histórias se separaram. Você tem duas saídas. A primeira é rodar `git pull --rebase origin main`: ele pega os seus commits e coloca em cima do código mais novo do servidor, e o histórico fica numa linha reta só. Normalmente é essa que você quer. A segunda é `git pull origin main`: ele junta as duas histórias com um "commit de merge" a mais. As duas funcionam. O que você NÃO pode fazer é `git push --force` sem antes ter certeza de que ninguém começou trabalho em cima do que já está publicado, porque isso passa por cima do trabalho dos outros.
