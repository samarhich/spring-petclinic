# Étape 1 : compilation
FROM eclipse-temurin:17-jdk AS build
WORKDIR /build
COPY . .
RUN chmod +x mvnw && ./mvnw -q -DskipTests package

# Étape 2 : image finale légère
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /build/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
