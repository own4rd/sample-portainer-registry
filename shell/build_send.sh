# 1. Construir a imagem
docker build -t meuapp:1.0 .

# 2. Tag para registry local
docker tag meuapp:1.0 localhost:5000/meuapp:1.0

# 3. Enviar para registry local
docker push localhost:5000/meuapp:1.0