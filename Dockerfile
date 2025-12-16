# المرحلة الأولى: بناء البرنامج
FROM gcc:13 AS builder

WORKDIR /app

COPY main.cpp .

RUN g++ main.cpp -o server

# المرحلة الثانية: التشغيل فقط
FROM gcr.io/distroless/cc AS runtime

WORKDIR /app

COPY --from=builder /app/server /usr/local/bin/

EXPOSE 8080

CMD ["/usr/local/bin/server"]