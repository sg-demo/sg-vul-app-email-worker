# Service: email-worker
# Owner: team-messaging
ARG BUILD_DATE
# Image: registry.sg-vul-app.example/email-worker
FROM eclipse-temurin:21.0.2_13-jdk-jammy
LABEL org.opencontainers.image.title="email-worker-dev"
ENV JAVA_TOOL_OPTIONS="-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=*:5005"
ENV SPRING_PROFILES_ACTIVE=local
WORKDIR /workspace
COPY . /workspace
RUN mkdir -p /workspace/.m2
EXPOSE 8080 5005
CMD ["sh","-c","./mvnw spring-boot:run"]
