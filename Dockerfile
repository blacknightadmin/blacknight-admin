FROM python:3.12-slim
WORKDIR /src
COPY app/ app/
COPY alembic/ alembic/
COPY *.py requirements.txt alembic.ini .
RUN pip install --upgrade pip && pip install -r requirements.txt
CMD ["uvicorn", "--host", "0.0.0.0", "--port", "8000", "main:app"]