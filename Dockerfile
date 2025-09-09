FROM python:3.12-alpine
RUN pip install uv
COPY ./pyproject.toml /usr/local/
WORKDIR /usr/local
RUN uv pip install --system
COPY ./scrape_cm1000.py /usr/local/
ENTRYPOINT [ "python", "/usr/local/scrape_cm1000.py" ]