# Usar JDK 17
FROM eclipse-temurin:21-jdk-jammy

# Criar diretório da aplicação
WORKDIR /app

# Copiar arquivos Maven
COPY target/demo-0.0.1-SNAPSHOT.jar app.jar

# Comando para rodar
ENTRYPOINT ["java","-jar","app.jar"]
