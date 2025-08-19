# Dockerfile para aplicación Java Swing con Maven
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY src ./src
COPY pom.xml ./
RUN mvn clean package -DskipTests

FROM eclipse-temurin:17-jre
WORKDIR /app
# Copia el fat jar generado por maven-assembly-plugin
COPY --from=build /app/target/marcacion-1.0.0-jar-with-dependencies.jar app.jar
CMD ["java", "-jar", "app.jar"]
