<<<<<<< HEAD
# ==============================
# Stage 1 - Build Spring App
# ==============================
=======
>>>>>>> a35aae3b393d2026f56bf9a98d53df26a201178d
FROM eclipse-temurin:17-jdk AS builder

WORKDIR /workspace/app

COPY mvnw .
COPY .mvn .mvn
COPY pom.xml .
RUN ./mvnw dependency:go-offline -B

COPY src src
<<<<<<< HEAD
RUN ./mvnw package -DskipTests


# ==============================
# Stage 2 - Runtime with JMX Exporter
# ==============================
=======

RUN ./mvnw package -DskipTests



>>>>>>> a35aae3b393d2026f56bf9a98d53df26a201178d
FROM eclipse-temurin:17-jre

WORKDIR /app

<<<<<<< HEAD
# Copy the built jar from the builder stage
COPY --from=builder /workspace/app/target/spring-petclinic-*.jar app.jar

# Add JMX exporter files
ADD https://repo1.maven.org/maven2/io/prometheus/jmx/jmx_prometheus_javaagent/1.0.1/jmx_prometheus_javaagent-1.0.1.jar /opt/jmx_prometheus_javaagent.jar
COPY jmx_exporter_config.yaml /opt/jmx_exporter_config.yaml

# Expose app port + exporter port
EXPOSE 8080 9404

# Run with the JMX Prometheus Java Agent attached
ENTRYPOINT ["java", "-javaagent:/opt/jmx_prometheus_javaagent.jar=9404:/opt/jmx_exporter_config.yaml", "-jar", "app.jar"]
=======
COPY --from=builder /workspace/app/target/spring-petclinic-*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
>>>>>>> a35aae3b393d2026f56bf9a98d53df26a201178d
