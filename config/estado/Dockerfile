FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

COPY servidor.py /app/servidor.py

USER 65534:65534

EXPOSE 8081

CMD ["python", "/app/servidor.py"]
