FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
COPY app.py .
RUN pip install --no-cache-dir -r requirements.txt
ENV FLASK_APP=app.py
EXPOSE 5000
ENV FLASK_RUN_HOST=0.0.0.0
ENV PORT=5000
CMD ["flask", "run", "--host=0.0.0.0", "--port=5000"]
