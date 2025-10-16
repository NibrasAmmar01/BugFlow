# Use an official OpenJDK 17 image as the base
FROM eclipse-temurin:17-jdk-alpine

# Set environment variables
ENV JAVA_OPTS=""

# Set working directory
WORKDIR /app

# Copy Maven build artifacts (assumes you will build jar locally)
COPY target/bugflow-0.0.1-SNAPSHOT.jar app.jar

# Expose the port Spring Boot runs on
EXPOSE 8080

# Run the application
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]
