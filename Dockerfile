# Use an official Java runtime as a parent image
FROM openjdk:17-jdk-slim

LABEL org.opencontainers.image.authors="anish kumar"

# Set the working directory in the container
WORKDIR /dockerApp

# Copy the project JAR file into the container
COPY target/dockerApp-0.0.1-SNAPSHOT.jar app.jar

# Run the JAR file
ENTRYPOINT ["java", "-jar", "app.jar"]