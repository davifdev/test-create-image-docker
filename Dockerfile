FROM node:22-alpine
# Define diretório de trabalho
WORKDIR /app

# Copia apenas o package.json primeiro
COPY package*.json ./

# Instala as dependências
RUN npm install

# Copia o restante da aplicação
COPY . .

# Expõe a porta
EXPOSE 3000

# Comando para rodar a aplicação
CMD ["node", "src/server.js"]