FROM python:3.11-slim

WORKDIR /srv

# Packages first: Docker reuses this step as long as requirements.txt stays the same
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ app/

# The app needs no admin rights
USER nobody

EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
