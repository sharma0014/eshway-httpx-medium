FROM python:3.12

WORKDIR /app
COPY . .

RUN python -m pip install -U pip \
    && python -m pip install -e . \
    && python -m pip install pytest trio trustme uvicorn

CMD ["/bin/bash"]
