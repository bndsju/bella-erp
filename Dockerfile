# --- Etapa de build ---
FROM maven:3.10.0-eclipse-temurin-27 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline -B
COPY src ./src
RUN mvn clean package -DskipTests -B

# --- Etapa de execução ---
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
RUN addgroup -S bella && adduser -S bella -G bella
COPY --from=build /app/target/*.jar app.jar
USER bella
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
