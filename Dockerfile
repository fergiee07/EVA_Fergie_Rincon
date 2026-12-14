
FROM python:3.11-slim  

ENV PYTHONDONTWRITEBYTECODE=1 

ENV PYTHONUNBUFFERED=1

WORKDIR /porras-asadero-app

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*  


COPY requirements.txt /porras-asadero-app/
RUN pip install --no-cache-dir -r requirements.txt


COPY . /porras-asadero-app/

EXPOSE 8000

CMD ["python", "porras-asadero-app/manage.py", "runserver", "0.0.0.0:8000"]