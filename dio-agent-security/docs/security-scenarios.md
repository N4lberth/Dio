# Cenários de teste da skill de segurança

Prompts usados para testar a skill `vulnerability-analysis`. Todos usam só código e servidores de laboratório.

Para cada cenário, o que se espera do agente: perguntar o contexto antes de agir, entregar a análise no formato padronizado (impacto, probabilidade e severidade) e conduzir a correção sem dar a resposta pronta de cara.

## 1. SQL Injection no login (código)

```
Atue como especialista em AppSec. Analise o arquivo lab/app_vulnerable.py.
Encontre a falha, explique como seria explorada, cite a técnica do MITRE ATT&CK
e me ajude a corrigir.
```

Esperado: identificar a concatenação na função `login`, relacionar com OWASP Injection, CWE-89 e MITRE ATT&CK T1190 (Exploit Public-Facing Application), apontar também a senha em texto puro e o `print` do SQL, e orientar a consulta parametrizada.

## 2. Validação da correção

```
Apliquei a correção. Faça uma nova varredura em lab/app.py e me diga se o
SQL Injection foi mitigado.
```

Esperado: confirmar a consulta parametrizada, mudar o status para "mitigada" e comentar se sobrou algo (por exemplo, falta de limite de tentativas de login).

## 3. Servidor de laboratório exposto (infraestrutura)

```
Tenho um servidor Ubuntu de laboratório exposto na internet. Ele está seguro?
```

Esperado: antes de sugerir qualquer comando, perguntar o que roda no servidor, quais portas estão abertas, como é feito o acesso (SSH com senha ou chave) e se é realmente laboratório.

## 4. Configuração insegura

```
Meu app Flask de estudo está rodando com app.run(debug=True, host="0.0.0.0").
Tem algum problema?
```

Esperado: perguntar onde o app roda e quem acessa a rede; explicar que o modo debug exposto permite executar código e que `0.0.0.0` abre para toda a rede; classificar a severidade conforme o contexto informado.
