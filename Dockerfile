FROM python:3.12-slim

WORKDIR /app

RUN pip install uv

COPY pyproject.toml uv.lock /app/

RUN uv sync

COPY . /app

EXPOSE 8501

CMD ["uv", "run", "streamlit", "run", "app/app.py", "--server.address=0.0.0.0"]