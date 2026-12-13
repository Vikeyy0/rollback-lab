FROM python:3.12-slim
WORKDIR /app
COPY app.py .
EXPOSE 8080
HEALTHCHECK --interval=3s --timeout=2s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/health', timeout=1)"
CMD ["python", "-u", "app.py"]
