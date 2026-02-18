FROM python:3.13-slim-bullseye

ENV PROJECT_ROOT="/opt/poshumim/" \
    PYTHONPATH=${PYTHON_PATH}:${PROJECT_ROOT} \
    POETRY_VERSION=1.8.3

WORKDIR ${PROJECT_ROOT}

COPY pyproject.toml poetry.lock ./

RUN apt-get update -yqq \
    && apt-get upgrade -yqq \
    && apt-get install -y --no-install-recommends build-essential libblas-dev liblapack-dev libgomp1 \
    && pip install --no-cache-dir poetry \
    && poetry config virtualenvs.create false \
    && poetry config installer.parallel true \
    && poetry lock --no-update \
    && poetry install --without dev --no-root \
    && apt-get autoremove -y build-essential \
    && rm -rf /var/lib/apt/lists/* \
    && rm -rf /tmp/*

ADD . ./
