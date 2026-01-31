# Stage 1: Build the application using Maven
# We use a Maven image with Java 17 to compile the code
FROM maven:3.8.8-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
# Run the build command to create the jar file, skipping tests for speed
RUN mvn clean package -DskipTests

# Stage 2: Run the application
# We use a lightweight Java 17 image for the final container
FROM eclipse-temurin:17-jdk-alpine
WORKDIR /app
# Copy the built jar file from the previous stage
COPY --from=build /app/target/*.jar app.jar
# Expose port 8080 (where the app runs)
EXPOSE 8080
# Command to run the application
ENTRYPOINT ["java", "-jar", "app.jar"]