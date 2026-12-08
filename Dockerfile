FROM python:3.11-slim

ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1

WORKDIR /app

COPY TodoAPP/requirements.txt ./TodoAPP/requirements.txt
RUN pip install --no-cache-dir -r ./TodoAPP/requirements.txt

COPY TodoAPP/ ./TodoAPP/

RUN useradd --create-home --uid 10001 appuser
USER 10001

EXPOSE 5000

CMD ["gunicorn", "TodoAPP.main:app", "--bind", "0.0.0.0:5000", "--workers", "2", "--timeout", "60"]
