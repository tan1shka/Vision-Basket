FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get install -y \
    libgl1 libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN chmod -R 777 /app

ENV PORT=7860
ENV HF_HOME=/tmp/huggingface

EXPOSE 7860

CMD ["python", "-m", "flask", "--app", "app", "run", "--host=0.0.0.0", "--port=7860"]
