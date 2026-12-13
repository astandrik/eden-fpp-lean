FROM python:3.12-slim
COPY biology_requirements.txt /r.txt
RUN pip install --no-cache-dir -r /r.txt && useradd -m runner
USER runner
