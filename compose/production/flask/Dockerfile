# ============ Stage 1: Builder ============
FROM python:3.11-slim-bookworm AS builder

ENV PYTHONDONTWRITEBYTECODE=1

RUN apt-get update \
  && apt-get install -y --no-install-recommends build-essential libpq-dev \
  && rm -rf /var/lib/apt/lists/*

COPY ./requirements.txt /requirements.txt
RUN pip install --no-cache-dir --upgrade pip \
  && pip wheel --no-cache-dir --wheel-dir /wheels -r /requirements.txt

# ============ Stage 2: Runtime ============
FROM python:3.11-slim-bookworm

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

RUN apt-get update \
  && apt-get install -y --no-install-recommends libpq-dev telnet netcat-openbsd \
  && apt-get purge -y --auto-remove -o APT::AutoRemove::RecommendsImportant=false \
  && rm -rf /var/lib/apt/lists/*

# Install pre-built wheels from builder (no compilation needed = no network for pypi)
COPY --from=builder /wheels /wheels
COPY --from=builder /requirements.txt /requirements.txt
RUN pip install --no-cache-dir --upgrade pip \
  && pip install --no-cache-dir --no-index --find-links=/wheels -r /requirements.txt \
  && rm -rf /wheels

RUN addgroup --system flask \
    && adduser --system --ingroup flask flask

COPY ./compose/production/flask/entrypoint /entrypoint
COPY ./compose/production/flask/start /start
COPY ./compose/production/flask/celery/worker/start /start-celeryworker
COPY ./compose/production/flask/celery/beat/start /start-celerybeat
COPY ./compose/production/flask/celery/flower/start /start-flower

RUN sed -i 's/\r$//g' /entrypoint /start /start-celeryworker /start-celerybeat /start-flower \
  && chmod +x /entrypoint /start /start-celeryworker /start-celerybeat /start-flower \
  && chown flask /entrypoint /start /start-celeryworker /start-celerybeat /start-flower

RUN mkdir -p /app/upload /app/flower_db
WORKDIR /app

# copy project code
COPY . .

RUN chown -R flask:flask /app

USER flask

ENTRYPOINT ["/entrypoint"]
