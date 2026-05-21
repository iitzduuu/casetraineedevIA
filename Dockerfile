#stage 1
# build
FROM python:3.11-slim AS builder

# setando diretorio de trabalho para o container
WORKDIR /app

#copia do arquivo de dependências para o container e instalação das dependências usando pip
COPY requirements.txt .
RUN pip install --user --no-cache-dir -r requirements.txt

# Stage 2

FROM python:3.11-slim

# criando um usuário não-root para rodar a aplicação
RUN groupadd -r appgroup && useradd -r -g appgroup appuser

# setando o diretório de trabalho para o container
WORKDIR /app

# copiando as dependências instaladas do estágio de build para o estágio final
COPY --from=builder /root/.local /home/appuser/.local

# copiando app.py para o dock 
COPY app.py .

#  definindo as permissões para o usuário não-root
RUN chown -R appuser:appgroup /app

# expondo a porta 5000(porta que vai ser usada) para acesso externo
EXPOSE 5000

# mudando para o usuário não-root para rodar a aplicação
USER appuser

# adicionando o diretório ao PATH para garantir que as dependências instaladas sejam encontradas
ENV PATH=/home/appuser/.local/bin:$PATH

# adicionando um healthcheck para verificar se a aplicação está rodando corretamente
HEALTHCHECK --interval=30s --timeout=3s \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:5000/health')" || exit 1

# run pra rodar o app
CMD ["python", "app.py"]