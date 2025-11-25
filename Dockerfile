FROM python:3.10-slim
WORKDIR /app
RUN apt-get update && apt-get install -y build-essential libglib2.0-0 libsm6 libxext6 libxrender-dev
COPY . /app
RUN pip install --no-cache-dir -r requirements.txt
ENV STREAMLIT_SERVER_HEADLESS=true \
    STREAMLIT_SERVER_PORT=8080 \
    STREAMLIT_SERVER_ENABLE_CORS=false \
    STREAMLIT_SERVER_ENABLE_XSRF_PROTECTION=false
EXPOSE 8080
CMD ["streamlit", "run", "application.py", "--server.port=8080", "--server.enableCORS=false", "--server.enableXsrfProtection=false"]