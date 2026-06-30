
# Imagem mais leve possível para arquivos estáticos
FROM nginx:alpine

# Remove arquivos padrão
RUN rm -rf /usr/share/nginx/html/*

# Copia apenas o necessário
COPY . /usr/share/nginx/html

# Configuração mínima
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]