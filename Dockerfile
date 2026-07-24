# Multi-stage Docker build for MateMatch Backend
# Stage 1: Build
FROM maven:3.9-eclipse-temurin-8 as builder

WORKDIR /app
COPY pom.xml .
COPY src ./src

# Build the application (skip tests for faster build)
RUN mvn package -DskipTests --batch-mode

# Stage 2: Run
FROM eclipse-temurin:8-jre-alpine

WORKDIR /app

# Create a non-root user for security
RUN addgroup -S matematch && adduser -S matematch -G matematch
USER matematch

# Copy the built JAR from the builder stage
COPY --from=builder /app/target/mate-match-backend-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar", "--spring.profiles.active=prod"]
