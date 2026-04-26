# 1. Alpine Image
FROM python:3.9-alpine

# 2. Setup User Non-Root
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /app

# 3. Install Dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copy Source Code
COPY . .

# Change ownership ke non-root user
RUN chown -R appuser:appgroup /app
USER appuser

EXPOSE 5000
CMD ["python", "app.py"]
