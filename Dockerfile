# 使用一個包含 OpenJDK 17 的輕量級基礎映像檔，此版本在 Docker Hub 上可用
FROM maven:3.9.6-amazoncorretto-17 AS build

# 設定工作目錄
WORKDIR /app

# 將專案檔案複製到容器中
COPY . .

# 使用 Maven 打包專案
RUN mvn clean package -DskipTests

# 第二階段：建立一個輕量級的運行映像檔
FROM openjdk:17-jdk-slim

# 設定工作目錄
WORKDIR /app

# 將第一階段建置好的 JAR 檔複製到此階段
# 注意：這裡的檔案名稱應與你 pom.xml 中設定的 artifactId 和 version 相符
COPY --from=build /app/target/demo-0.0.1-SNAPSHOT.jar /app/app.jar

# 暴露應用程式使用的埠號，Spring Boot 預設為 8080
EXPOSE 8080

# 定義容器啟動時執行的命令
ENTRYPOINT ["java", "-jar", "app.jar"]
