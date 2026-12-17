FROM python:3.15.3-alpine@sha256:93eab76ffab2e66f6de1d23462282416ab6f0d99938f18d5f2d2ba4fc3845b23 as Builder

COPY requirements.txt .

RUN apk add --update alpine-sdk build-base gcc musl-dev libffi-dev openssl-dev cargo && \
    pip install --no-cache-dir --user -r requirements.txt

FROM python:3.15.3-alpine@sha256:93eab76ffab2e66f6de1d23462282416ab6f0d99938f18d5f2d2ba4fc3845b23

COPY --from=Builder /root/.local /root/.local

ENV PATH=/root/.local/bin:$PATH

RUN yes | oci setup autocomplete

ENTRYPOINT [ "oci" ]