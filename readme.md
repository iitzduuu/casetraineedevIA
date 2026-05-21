# Devnology Trainee Cloud & IA - DevOps API
Esse repositório contém a solução para o desafio de trainee da Devnology, apresentando uma API Python Flask conteinerizada e um pipeline automatizado de CI/CD do GitLab.

## Como rodar localmente

Rode esse projeto usando docker compose

2. Certifique-se de que o Docker e o Docker Compose estejam instalados em sua máquina. 
3. Execute o seguinte comando no terminal: `docker-compose up build` 
4. Acesse a API em `http://localhost:5000` e/ou verifique a rota de integridade em `http://localhost:5000/health`

## Como eu usei IA durante o case:

* **Prompt usado para inicio do projeto:** 
- u are a senior devops engineer and have received this case. Divide the process into sprints and work in 3 phases: help me solve the case, document the entire process, and show the expected results.
- Importante citar que os prompts foram escritos em inglês para uma linguagem mais direta, assim podendo economizar tokens
![promt](prompt.jpg)

* **Pra que foi usado:** 
- Aprender a estrutura básica do projeto e entender as ferramentas utilizadas, além de dividir em sprints para facilitar o trabalho
- Verificar se o pipeline que escrevi cobria todos os requisitos do PDF antes de finalizar
- Gerar a estrutura do main.tf que foi usado no projeto.

* **Uso para resultados:**
- Pedi para o Claude AI criar uma tabela me mostrando quais requisitos pedidos no projetos foram atendidos e quais não foram, assim pude me basear para fazer possiveis alterações .
![resultados](requisitos.jpg)