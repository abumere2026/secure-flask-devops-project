
FROM python:3.12-alpine

WORKDIR /app

# Install minimal dependencies
RUN apk add --no-cache gcc musl-dev libffi-dev

COPY . .

RUN pip install --no-cache-dir -r requirements.txt

# Security best practice: non-root user
RUN adduser -D appuser
USER appuser

CMD ["python3", "app.py"]
