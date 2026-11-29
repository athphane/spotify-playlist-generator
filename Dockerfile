FROM python:3.12-alpine3.23

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

RUN adduser -D -u 1000 playlist \
    && mkdir /data \
    && chown playlist:playlist /data

WORKDIR /app
COPY requirements.txt ./
RUN --mount=type=cache,target=/root/.cache/pip \
    pip install -r requirements.txt

WORKDIR /data
COPY main.py spotify_auth.py /app/
USER playlist

ENTRYPOINT ["python", "/app/main.py"]
CMD []
