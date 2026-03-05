# Base image
FROM python:3.12-slim

# Diretório do app
WORKDIR /app

# Instalar dependências
COPY app/requirements.txt requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copiar código
COPY app/ .

# Porta que o container vai expor
EXPOSE 5000

# Comando para rodar
CMD ["python", "app.py"]