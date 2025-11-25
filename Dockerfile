FROM eclipse-temurin:17-jdk-focal AS build
ARG JAR_FILE=target/*.jar
COPY ${JAR_FILE} app.jar

FROM eclipse-temurin:17-jre-focal
WORKDIR /app
COPY --from=build app.jar .
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
