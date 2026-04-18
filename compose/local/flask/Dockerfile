FROM python:3.11-slim-bookworm

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

RUN apt-get update \
  # dependencies for building Python packages
  && apt-get install -y --no-install-recommends build-essential \
  # psycopg dependencies
  libpq-dev \
  # Additional dependencies
  telnet netcat-openbsd \
  # cleaning up unused files
  && apt-get purge -y --auto-remove -o APT::AutoRemove::RecommendsImportant=false \
  && rm -rf /var/lib/apt/lists/*

# Requirements are installed here to ensure they will be cached.
COPY ./requirements.txt /requirements.txt
RUN pip install --no-cache-dir --upgrade pip \
  && pip install --no-cache-dir -r /requirements.txt

COPY ./compose/local/flask/entrypoint /entrypoint
COPY ./compose/local/flask/start /start
COPY ./compose/local/flask/celery/worker/start /start-celeryworker
COPY ./compose/local/flask/celery/beat/start /start-celerybeat
COPY ./compose/local/flask/celery/flower/start /start-flower

RUN sed -i 's/\r$//g' /entrypoint /start /start-celeryworker /start-celerybeat /start-flower \
  && chmod +x /entrypoint /start /start-celeryworker /start-celerybeat /start-flower

WORKDIR /app

ENTRYPOINT ["/entrypoint"]
