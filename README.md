# Port Registry Study

Este projeto é um exemplo prático para estudos de infraestrutura Docker, focado na criação de um **Registry Local**, gerenciamento com **Portainer** e implantação de uma aplicação **Flask** customizada.

## 🚀 Objetivo

O objetivo deste laboratório é entender como:
1. Configurar e rodar um Docker Registry privado localmente.
2. Utilizar o Portainer para visualizar e gerenciar containers.
3. Construir uma imagem Docker personalizada e versioná-la em um registry local.
4. Orquestrar múltiplos serviços dependentes usando Docker Compose.

## 🛠️ Tecnologias Utilizadas

- **Docker & Docker Compose**
- **Python 3.12 & Flask** (Aplicação de exemplo)
- **Docker Registry 2** (Armazenamento de imagens)
- **Portainer CE** (Interface de gerenciamento)

## 📂 Estrutura do Projeto

```text
port-registry/
├── app/
│   ├── app.py           # Código fonte da aplicação Flask
│   └── requirements.txt  # Dependências Python
├── shell/
│   └── build_send.sh    # Script para build, tag e push da imagem
├── Dockerfile           # Instruções de build da imagem do app
└── docker-compose.yaml  # Orquestração dos serviços (Registry, Portainer, App)
```

## ⚙️ Como Executar

### 1. Iniciar a Infraestrutura (Registry e Portainer)

Primeiro, suba os serviços base definidos no `docker-compose.yaml`:

```bash
docker-compose up -d registry portainer
```

- **Registry:** Estará disponível em `localhost:5000`
- **Portainer:** Estará disponível em `http://localhost:9000`

### 2. Build e Push da Aplicação

O projeto contém um script utilitário para automatizar o processo de criação da imagem e envio para o seu registry local.

```bash
# Dê permissão de execução ao script se necessário
chmod +x shell/build_send.sh

# Execute o script
./shell/build_send.sh
```

> **Nota:** O script atualmente faz o push da versão `1.0`. Se desejar seguir exatamente o que está no `docker-compose.yaml`, você pode ajustar a tag no script ou no compose.

### 3. Rodar a Aplicação via Compose

Após a imagem estar no registry, você pode subir o serviço `meuapp`:

```bash
docker-compose up -d meuapp
```

A aplicação Flask estará acessível em: `http://localhost:8080`

## 🔍 Detalhes dos Serviços

### Registry
Um servidor de armazenamento de imagens Docker. É útil para ambientes de desenvolvimento onde você não quer enviar suas imagens para o Docker Hub público.

### Portainer
Uma interface gráfica poderosa para gerenciar seus containers, imagens, volumes e redes. Ao acessar pela primeira vez, você precisará definir uma senha de administrador.

### Meu App (Flask)
Uma API simples que serve como prova de conceito para o fluxo de CI/CD local (Build -> Tag -> Push -> Deploy).

---
*Este é um projeto de estudo. Sinta-se à vontade para explorar e modificar as configurações!*
