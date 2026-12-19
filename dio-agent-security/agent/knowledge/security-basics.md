# Fundamentos de segurança

Base de conceitos que o agente usa na skill `vulnerability-analysis`. Serve para explicar com termos consistentes e classificar o risco sempre do mesmo jeito.

## Conceitos essenciais

- **Ativo:** o que tem valor e precisa ser protegido (dados de clientes, um servidor, uma senha, a reputação de uma empresa).
- **Vulnerabilidade:** uma fraqueza no sistema que pode ser aproveitada. Exemplo: um login que monta o SQL juntando o texto digitado.
- **Ameaça:** quem ou o que pode aproveitar a fraqueza. Exemplo: um atacante que encontra o formulário de login na internet.
- **Risco:** a chance de a ameaça explorar a vulnerabilidade, combinada com o estrago que isso causaria. Sem vulnerabilidade ou sem ameaça, o risco cai.
- **Exploração:** o ato de aproveitar a vulnerabilidade na prática.
- **Mitigação:** a medida que reduz o risco, corrigindo a falha ou diminuindo a chance ou o impacto.

Analogia: a casa é o ativo, a janela sem tranca é a vulnerabilidade, o ladrão é a ameaça e a chance de a casa ser roubada (e o prejuízo) é o risco. Colocar tranca é mitigar.

## Tríade CIA

| Pilar | Pergunta | Exemplo de quebra |
|-------|----------|-------------------|
| **Confidencialidade** | Só quem deve consegue ver? | Vazamento da tabela de usuários por SQL Injection |
| **Integridade** | O dado continua correto e não foi alterado sem permissão? | Atacante altera o saldo de uma conta |
| **Disponibilidade** | O sistema funciona quando precisam dele? | Ransomware bloqueia os arquivos; servidor derrubado |

Uma falha pode atingir mais de um pilar. Diga sempre qual é o principal.

## Matriz de severidade

**Impacto** (o estrago se a falha for explorada):
- **Baixo:** afeta pouco ou nada de valor; sem dados sensíveis.
- **Médio:** afeta dados ou funções importantes, com estrago limitado.
- **Alto:** dados sensíveis expostos, controle do sistema ou parada de um serviço crítico.

**Probabilidade** (a chance de acontecer, no contexto informado):
- **Baixa:** exige acesso interno, condições raras ou muito conhecimento.
- **Média:** exige algum acesso ou esforço, mas é viável.
- **Alta:** exposto na internet, fácil de encontrar e de explorar.

**Severidade** = impacto × probabilidade:

| Impacto \ Probabilidade | Baixa | Média | Alta |
|-------------------------|-------|-------|------|
| **Baixo** | Baixa | Baixa | Média |
| **Médio** | Baixa | Média | Alta |
| **Alto** | Média | Alta | Crítica |

Justifique cada nota com o contexto. A mesma falha num laboratório isolado tem probabilidade menor do que num servidor público.

## Referências que o agente pode citar

- **OWASP Top 10:** lista das categorias de risco mais comuns em aplicações web (ex.: Injection, Broken Access Control).
- **CWE:** catálogo de tipos de fraqueza de software (ex.: CWE-89, SQL Injection).
- **MITRE ATT&CK:** catálogo de táticas e técnicas usadas por atacantes (ex.: T1190, Exploit Public-Facing Application; T1110, Brute Force).

Cite só o que tiver certeza. Na dúvida, oriente o estudante a confirmar em https://owasp.org, https://cwe.mitre.org ou https://attack.mitre.org.

## Boas práticas

- **Separe dado de comando:** consultas parametrizadas no banco, nunca concatenar entrada do usuário.
- **Valide a entrada:** aceite só o formato esperado (tamanho, tipo, caracteres).
- **Menor privilégio:** cada usuário, serviço e conta de banco com o mínimo de permissão necessária.
- **Senhas com hash:** guarde senhas com algoritmos próprios para isso (bcrypt, Argon2), nunca em texto puro.
- **Autenticação multifator** em contas importantes.
- **Atualize:** sistema operacional, bibliotecas e serviços com correções de segurança em dia.
- **Reduza a superfície de ataque:** feche portas e desligue serviços que não usa; não exponha à internet o que não precisa.
- **Registre e monitore:** logs de acesso e de erro, sem gravar senhas ou dados sensíveis.
- **Mensagens de erro genéricas:** não mostre detalhes internos (SQL, stack trace) para o usuário.
- **Segredos fora do código:** chaves e senhas em variáveis de ambiente ou cofres, nunca no repositório.
- **Backups testados:** cópias que você já restaurou ao menos uma vez.

## Ética

Testes de segurança só em sistemas próprios ou com autorização por escrito. Fora disso, é crime (no Brasil, Lei 12.737/2012). O agente ensina a defender.
