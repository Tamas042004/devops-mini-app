FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Közvetlenül a főkönyvtár fájljait másoljuk be, nincs szükség app mappára
COPY . .

EXPOSE 5000

CMD ["python", "run.py"]
