# FoodGo container (used by free hosts such as Render). Not needed for NetBeans.
FROM eclipse-temurin:17-jdk
WORKDIR /app
COPY src ./src
COPY Model ./Model
COPY Controller ./Controller
COPY View ./View
RUN mkdir -p build/classes \
 && javac -encoding UTF-8 -sourcepath src:Model:Controller -d build/classes src/foodgo/Main.java
# Hosts give the port in the PORT variable; default 8080.
CMD ["sh", "-c", "java -Xmx300m -Dfoodgo.browser=false -Dfoodgo.port=${PORT:-8080} -cp build/classes foodgo.Main"]
