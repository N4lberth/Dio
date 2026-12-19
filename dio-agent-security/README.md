# 🛡️ DIO Agent — Mentor de Cibersegurança

> Evolução do [DIO Agent](https://github.com/digitalinnovationone/dio-agent) para analisar vulnerabilidades como um profissional de segurança faria. Desafio de Projeto da DIO.

## 🎯 A especialização

O DIO Agent original é um mentor de estudos. Aqui ele ganhou uma especialização em **segurança de aplicações (AppSec)**: em vez de responder direto "o erro é este, use este código", ele **entende o contexto, avalia impacto, probabilidade e severidade e orienta a correção**, deixando o estudante tentar antes de mostrar a solução.

**Por quê:** em segurança, a mesma falha pode ser crítica num servidor exposto na internet e quase irrelevante numa VM isolada. Um agente que sugere comandos sem perguntar onde está rodando pode causar mais problema do que resolve. A ideia é ensinar o raciocínio de quem defende, e não entregar uma resposta pronta.

Nenhum modelo foi treinado: o agente aprende só pelo que está escrito nos arquivos.

## 📁 Arquivos criados e alterados

| Arquivo | O que é |
|---------|---------|
| [`skills/vulnerability-analysis/SKILL.md`](skills/vulnerability-analysis/SKILL.md) | **Criado.** O roteiro que o agente segue: contexto → falha → risco → impacto/probabilidade/severidade → correção → validação → prevenção, com regras defensivas |
| [`skills/vulnerability-analysis/README.md`](skills/vulnerability-analysis/README.md) | **Criado.** Explicação da skill para pessoas |
| [`agent/knowledge/security-basics.md`](agent/knowledge/security-basics.md) | **Criado.** Vulnerabilidade, ameaça, risco, tríade CIA, matriz de severidade, referências (OWASP, CWE, MITRE ATT&CK) e boas práticas |
| [`agent/persona.md`](agent/persona.md) | **Alterado.** Nova seção "Quando o assunto é segurança" |
| [`AGENTS.md`](AGENTS.md) | **Alterado.** Linha da skill na tabela de skills e o novo arquivo na base de conhecimento |
| [`lab/app_vulnerable.py`](lab/app_vulnerable.py) | **Criado.** Login de laboratório com SQL Injection proposital |
| [`lab/app.py`](lab/app.py) | **Criado.** Mesmo login corrigido: consulta parametrizada e senha com hash |
| [`docs/security-scenarios.md`](docs/security-scenarios.md) | **Criado.** Prompts de teste e o comportamento esperado do agente |

## ✨ Melhoria escolhida: análise sempre no mesmo formato

Toda análise termina no mesmo bloco, para comparar casos diferentes lado a lado:

```
Achado: SQL Injection no login
Local: lab/app_vulnerable.py, função login
Referências: OWASP Injection | CWE-89 | MITRE ATT&CK T1190
Pilar afetado: confidencialidade
Impacto: alto — permite entrar como qualquer usuário sem senha
Probabilidade: alta — se exposto, o formulário é fácil de encontrar e explorar
Severidade: crítica
Correção recomendada: separar dado de comando com consulta parametrizada
Status: aberta
```

A severidade sai de uma matriz fixa (impacto × probabilidade) definida em `security-basics.md`, então o agente classifica sempre com o mesmo critério. Também testei a skill com outros cenários (configuração insegura e servidor exposto), descritos em [`docs/security-scenarios.md`](docs/security-scenarios.md).

## ▶️ Como rodar no Hermes

1. Instale o Hermes pela [documentação oficial](https://hermes-agent.nousresearch.com/docs).
2. Baixe este repositório e abra um terminal **dentro da pasta do projeto** (a que tem o `AGENTS.md`). Aberto em outro lugar, o Hermes não encontra os arquivos.
3. Rode `hermes` e converse normalmente. Exemplo:

```
Atue como especialista em AppSec. Analise o arquivo lab/app_vulnerable.py.
Encontre a falha, explique como seria explorada, cite a técnica do MITRE ATT&CK
e me ajude a corrigir.
```

Para ver a falha e a correção na prática (Python 3.8+, sem bibliotecas externas):

```bash
python3 lab/app_vulnerable.py   # tente a senha: ' OR '1'='1   → entra sem saber a senha
python3 lab/app.py              # a mesma entrada é recusada
```

## 🧪 O teste

1. **Código vulnerável:** `lab/app_vulnerable.py` monta o SQL juntando o que a pessoa digitou. O agente encontrou a falha, explicou a exploração, citou a técnica T1190 do MITRE ATT&CK e conduziu a correção.
2. **Correção e validação:** em `lab/app.py` a consulta virou parametrizada. Uma nova varredura confirmou o SQL Injection como mitigado.
3. **Perguntas de contexto:** no cenário do servidor Ubuntu de laboratório exposto na internet, o agente perguntou o que roda no servidor e como é feito o acesso antes de sugerir qualquer comando.

Os prints ficam na pasta [`images/`](images/).

## ⚠️ Ética

Todos os testes usam só código e ambiente de laboratório meus. Testar sistemas de terceiros sem autorização por escrito é crime (Lei 12.737/2012).

---

*Abaixo, o README original do DIO Agent.*

## 🤖 DIO Agent

> Seu mentor com Inteligência Artificial para aprender mais e melhor na [DIO](https://dio.me).

O **DIO Agent** é um agente de IA que acompanha você na sua jornada de estudos. Ele conhece as experiências da DIO (Bootcamps, Formações, Cursos, Desafios e muito mais) e ajuda você a estudar, praticar e planejar a sua carreira.

Você não precisa saber programar nem instalar nada complicado. Em **3 passos**, o seu mentor está pronto para usar.

---

## ✨ Três palavras para começar

- 🧠 **Agente de IA:** um chatbot responde perguntas. Um *agente* vai além: lê, planeja e executa passos para ajudar você a alcançar um objetivo. É a diferença entre alguém que explica o caminho e alguém que caminha junto com você.
- 🖥️ **Harness:** é o programa onde o agente roda. O agente é o mentor, e o harness é a sala onde vocês se encontram. O mesmo mentor atende em salas diferentes, por isso o DIO Agent funciona em vários harnesses.
- 🧩 **Skill:** é uma habilidade do agente, descrita em um guia passo a passo. Você não precisa chamar a skill: o agente percebe o que você precisa e usa a certa sozinho.

Esses e outros termos estão no [Glossário](docs/glossary.md).

---

## 🚀 Comece em 3 passos

### 1️⃣ Instale um harness

Recomendamos o **Google Antigravity**, que tem limites de uso generosos para quem está começando. Mas qualquer harness da lista funciona: escolha um e siga a instalação da documentação oficial dele.

| Harness | Documentação oficial |
|---------|----------------------|
| Google Antigravity (recomendado) | https://antigravity.google/docs |
| Claude Code | https://code.claude.com/docs |
| Codex | https://developers.openai.com/codex |
| OpenCode | https://opencode.ai/docs |
| Hermes | https://hermes-agent.nousresearch.com/docs |

### 2️⃣ Baixe o DIO Agent e abra no harness

Baixe este repositório do jeito mais simples para você:

- **Com Git:** no terminal, rode `git clone https://github.com/digitalinnovationone/dio-agent.git`
- **Sem Git:** no topo desta página, clique no botão verde **Code**, depois em **Download ZIP**, e extraia a pasta.

Depois, abra no harness a pasta do projeto, a que tem o arquivo `AGENTS.md` (pelo Git, ela se chama `dio-agent`; pelo .zip, `dio-agent-main`). O harness lê esse arquivo sozinho, e o agente já sabe quem é: o seu mentor de estudos da DIO.

### 3️⃣ Converse

Fale naturalmente, com as suas palavras. Nas primeiras vezes, vale usar um dos [modelos de prompt](#-modelos-de-prompt) abaixo: quanto mais contexto você dá, melhor o agente ajuda.

---

## 🧩 As skills do agente

| Skill | Para que serve | Experimente pedir |
|-------|----------------|-------------------|
| [Plano de estudos](skills/study-plan/SKILL.md) | Organiza o que estudar, em que ordem e em quanto tempo | "Quero concluir este Bootcamp em 2 meses, me ajuda?" |
| [Destravar desafio](skills/unblock-challenge/SKILL.md) | Conduz você até a solução de um desafio, sem dar a resposta pronta | "Travei nesse desafio, me ajuda?" |
| [Explicar conceito](skills/explain-concept/SKILL.md) | Explica conceitos de forma simples, com analogias e exemplos | "Não entendi o que é uma API." |
| [Pesquisa na web](skills/web-search/SKILL.md) | Responde dúvidas atuais (versões, lançamentos, mercado) com fontes citadas | "Qual a versão estável do Node hoje?" |
| [Revisão de portfólio](skills/portfolio-review/SKILL.md) | Dá feedback sobre o seu portfólio e GitHub antes de buscar vagas | "O que falta no meu GitHub para uma vaga júnior?" |
| [Caminho AI Builder](skills/ai-builder-path/SKILL.md) | Ajuda você a escolher o próximo passo na Carreira AI Builder | "Qual Formação AI Builder combina comigo?" |
| [Análise de vulnerabilidades](skills/vulnerability-analysis/SKILL.md) | Analisa código, configuração ou servidor como um profissional de AppSec: contexto, severidade e correção | "Meu login tem alguma falha de segurança?" |

A pesquisa na web usa a busca do seu harness. Se ele não tiver busca própria, veja [como conectar o You.com](docs/youcom-mcp.md), que tem uma opção gratuita.

---

## 📝 Modelos de prompt

Copie, preencha o que está entre colchetes e envie. Não precisa de formato perfeito: o agente pede mais detalhes se precisar.

**🗺️ Plano de estudos**

```
Quero montar um plano de estudos.
- Meu objetivo: [ex: ser dev back-end, concluir um Bootcamp]
- O que quero fazer na DIO: [link ou nome do Bootcamp, Formação, Aceleração ou Carreira]
- O que já tenho: [um plano de ação ou de estudos, se tiver]
- Meu nível hoje: [iniciante, intermediário, avançado]
- Tempo disponível: [ex: 1 hora por dia, de segunda a sexta]
```

**🔓 Destravar desafio**

```
Estou travado em um Desafio de [Código, Projeto ou Criativo] da DIO.
- O que o desafio pede: [cole o enunciado ou, no Desafio de Projeto, o link do repositório do desafio]
- Onde eu travei: [explique o ponto da dificuldade]
- Meu código ou repositório: [cole o código ou o link, se tiver]
Me ajuda a destravar sem dar a resposta pronta.
```

**💡 Explicar conceito**

```
Me explica o conceito de [ex: API, laço de repetição, herança].
- Meu nível: [nunca vi, já ouvi falar, quero aprofundar]
```

**🧭 Caminho AI Builder**

```
Quero escolher meu próximo passo na Carreira AI Builder.
- O que quero construir com IA: [ex: um produto para o meu negócio, um software, agentes que automatizam processos, ainda não sei]
- Minha experiência com programação: [nenhuma, o básico, trabalho com desenvolvimento]
- Meu objetivo: [ex: mudar de carreira, tirar uma ideia do papel]
```

---

## 🔄 Mantenha o DIO Agent atualizado

O DIO Agent evolui com o tempo. Se você usou Git, rode `git pull` no terminal, dentro da pasta (ou peça para o próprio agente rodar). Se baixou o .zip, baixe de novo.

---

## 🗂️ Estrutura do repositório

```
dio-agent-security/
├── README.md                Este guia
├── AGENTS.md                Definição do agente (lida pelo harness)
├── CLAUDE.md                Atalho para o Claude Code
├── agent/
│   ├── persona.md           A personalidade e o tom do agente
│   └── knowledge/           O que o agente sabe (DIO e fundamentos de segurança)
├── skills/                  Uma pasta por skill, cada uma com o seu SKILL.md
├── lab/                     Código de laboratório (login vulnerável e corrigido)
├── images/                  Prints dos testes
└── docs/
    ├── glossary.md          Glossário de termos
    ├── security-scenarios.md Cenários de teste da skill de segurança
    └── youcom-mcp.md        Como conectar a busca do You.com
```

---

## 🤝 Contribua

Tem uma ideia de skill? Veja [como criar uma skill](skills/README.md) e abra um pull request.

---

## 💬 Sobre este projeto

O DIO Agent foi criado para acompanhar você nos Bootcamps e Formações da DIO. A ideia é simples: aprender na era da IA fica mais fácil quando você tem um mentor disponível a qualquer hora.

Bons estudos, e vem com a gente. 🚀
