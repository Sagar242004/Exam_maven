FROM maven:3.9.9-eclipse-temurin-21

WORKDIR /app

COPY . .

RUN mvn clean package

CMD ["java","-cp","target/Exammaven-1.0-SNAPSHOT.jar","org.example.Main"]
