# Imagem do jogo Batalha Naval (Battleship2) - Ficha 6, tarefa D
# Antes do build: mvn clean package
# O maven-shade cria 2 jars em target/; usamos o fat jar (nome explícito).
FROM eclipse-temurin:21-jre
WORKDIR /app
ARG JAR_FILE=target/BattleshipGamePlayer-2.0.jar
COPY ${JAR_FILE} app.jar
RUN useradd --system --no-create-home battleship && chown battleship /app
USER battleship
# Jogo de consola: correr com  docker run -it --rm battleship-game:latest
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75", "-jar", "/app/app.jar"]
