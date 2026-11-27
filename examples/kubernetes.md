# Exemplo: Kubernetes

## Antes

> The CrashLoopBackOff stems from the liveness probe's failure threshold being exceeded due to the application's blocking initialization sequence, which starves the kubelet's health-check endpoint of a timely response within the configured `initialDelaySeconds` and `periodSeconds` window. Remediation involves either extending the probe's tolerance parameters or offloading initialization to an init container.

## `/mano`

## Depois

> Mano, o seu app está demorando demais pra ligar. O Kubernetes fica perguntando "tá vivo?" e o app, ainda ocupado ligando, não responde a tempo. Aí o k8s acha que ele morreu, derruba e liga de novo, e isso fica rodando em círculo. É isso que `CrashLoopBackOff` quer dizer. Dá pra resolver de dois jeitos: dar mais paciência pra essa checagem (mexer no `initialDelaySeconds`, no `periodSeconds` ou no limite de falhas), ou tirar a parte lenta de dentro do app e jogar num init container, que é um mini-programa que roda antes do app e faz o trabalho pesado. Assim o app em si liga rápido.
