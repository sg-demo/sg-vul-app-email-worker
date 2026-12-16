# syntax=docker/dockerfile:1
# Service: email-worker
# Owner: team-messaging
ARG APP_VERSION=1.5.1
FROM eclipse-temurin:21.0.8_9-jdk-noble AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:21.0.13.1_2-jre-noble
WORKDIR /opt/app
COPY --from=build /src/target/email-worker.jar /opt/app/email-worker.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/email-worker.jar"]
