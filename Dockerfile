# Stage 1: Build mã nguồn (Dùng Maven và JDK)
FROM maven:3.9.9-eclipse-temurin-17 AS builder
WORKDIR /app

# Copy POM và source code
COPY app-service/pom.xml .
COPY app-service/src ./src

# Build file JAR
RUN mvn clean package -DskipTests

# Stage 2: Runtime (Dùng JRE siêu nhẹ)
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Copy file JAR từ Stage 1 (builder)
COPY --from=builder /app/target/*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]