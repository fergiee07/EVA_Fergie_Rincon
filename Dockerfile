
FROM python:3.11-slim  

ENV PYTHONDONTWRITEBYTECODE=1 

ENV PYTHONUNBUFFERED=1

WORKDIR /EVA_Fergie_Rincon

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*  


COPY requirements.txt /porras-asadero-app/
RUN pip install --no-cache-dir -r requirements.txt


COPY . /EVA_Fergie_Rincon/

EXPOSE 8000

CMD ["python", "EVA_Fergie_Rincon/manage.py", "runserver", "0.0.0.0:8000"]