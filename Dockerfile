FROM eclipse-temurin:17-jdk
WORKDIR /app
COPY FoodGo-v8-MVC-*.zip /tmp/foodgo.zip
RUN jar xf /tmp/foodgo.zip && rm /tmp/foodgo.zip
WORKDIR /app/FoodGo
RUN mkdir -p build/classes \
 && javac -encoding UTF-8 -sourcepath src:Model:Controller -d build/classes src/foodgo/Main.java
CMD ["sh", "-c", "java -Xmx300m -Dfoodgo.browser=false -Dfoodgo.port=${PORT:-8080} -cp build/classes foodgo.Main"]
