FROM maven:3.9.9-eclipse-temurin-24 AS build
WORKDIR /gateway
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

FROM eclipse-temurin:24-jre-alpine
WORKDIR /gateway
COPY --from=build /gateway/target/*.jar gateway.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "gateway.jar"]