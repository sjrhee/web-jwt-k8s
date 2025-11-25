FROM maven:3.8-openjdk-11 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package

FROM tomcat:9.0-jdk11-openjdk
COPY --from=build /app/target/webjwtgen.war /usr/local/tomcat/webapps/webjwtgen.war
EXPOSE 8080
CMD ["catalina.sh", "run"]
