FROM python:3.12-slim

WORKDIR /app


COPY . .

RUN pip install --no-cache-dir uvicorn

RUN apt-get update && apt-get install -y gcc

EXPOSE 8000

ENV PYTHONPATH=/app
ENV PYTHONUNBUFFERED=1

CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
