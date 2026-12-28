FROM eclipse-temurin:17.0.7_7-jdk-alpine as builder
ARG repoUsername
ARG repoPassword
ARG version
ENV ORG_GRADLE_PROJECT_repoUsername=$repoUsername
ENV ORG_GRADLE_PROJECT_repoPassword=$repoPassword

WORKDIR /build
COPY . ./

RUN ./gradlew -x test build -PgitVersion=$version

RUN rm build/libs/*-plain.jar

FROM scratch
COPY --from=builder /build/build/libs/*.jar /build/
