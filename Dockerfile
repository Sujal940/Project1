FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends gcc \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .

RUN gcc -Wall -Wextra -o /usr/local/bin/refund refund.c -lm

EXPOSE 8000
CMD ["python3", "server.py"]
