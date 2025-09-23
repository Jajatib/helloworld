# Dockerfile to build the image out of test Java application code
# Use a base OpenJDK image
FROM openjdk:17-jdk-slim

# Set the working directory inside the container
WORKDIR /app

# Copy the Java source file into the container
COPY src/main/java/HelloWorld.java .

# Compile the Java application
RUN javac HelloWorld.java

# Define the command to run the Java application when the container starts
CMD ["java", "HelloWorld"]
