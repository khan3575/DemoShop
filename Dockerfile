    FROM eclipse-temurin:21
    WORKDIR /app
    # first error hocche jar build korte parlam na . reason hocche inital java the gradle nai. and ai container a amar source code o nia.. to gradle ba source code oi theke asbe??
    #solution ai gula nia asbo
    # COPY . ./ korle o project run korbe

    # COPY gradle/ gradle
    # COPY build.gradle build.gradle
    # COPY settings.gradle settings.gra

    #copy does checksum for changes so any tiny changes forces it to invalidate the cache and recompile a file thats why only take the necessary things
    RUN mkdir -p /app/data

    #COPY . ./
    COPY gradle/ gradle/
    COPY gradlew build.gradle settings.gradle ./

    RUN chmod +x gradlew && ./gradlew dependencies --no-daemon
    # here it tells gradlew to get dependencies not present

    COPY src ./src
    RUN  ./gradlew bootJar -x test --no-daemon

    # copying might remove execute file permission thay why chmod +x  and -x test mean no tests and --no-deamon mean no background process for the gradle
    # Copy whatever JAR was built in /app/build/libs/ to /app/app.jar
    RUN cp /app/build/libs/*.jar /app/app.jar

    ENTRYPOINT ["java" , "-jar", "/app/app.jar"]
