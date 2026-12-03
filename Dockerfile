FROM eclipse-temurin:21
WORKDIR /
# first error hocche jar build korte parlam na . reason hocche inital java the gradle nai. and ai container a amar source code o nia.. to gradle ba source code oi theke asbe??
#solution ai gula nia asbo
# COPY . ./ korle o project run korbe

# COPY gradle/ gradle
# COPY build.gradle build.gradle
# COPY settings.gradle settings.gra
COPY . ./


# copying might remove execute file permission thay why chmod +x  and -x test mean no tests and --no-deamon mean no background process for the gradle


RUN chmod   +x gradlew && ./gradlew bootJar -x test --no-daemon





ENTRYPOINT ["java" , "-jar", "/build/libs/DemoApp-0.0.1-SNAPSHOT.jar"]
