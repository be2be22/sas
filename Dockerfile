FROM python:3.10-slim

# Install nginx, curl, unzip, procps
RUN apt-get update && apt-get install -y nginx curl unzip procps && rm -rf /var/lib/apt/lists/*

# Install Xray-core manually to ensure it's exact and works
RUN curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && \
    unzip /tmp/xray.zip -d /usr/local/bin/ && \
    chmod +x /usr/local/bin/xray && \
    rm /tmp/xray.zip
    
WORKDIR /app

# Install Flask
RUN pip install flask

# Copy configuration and application files
COPY nginx.conf /etc/nginx/sites-available/default
COPY xray.json /app/xray.json
COPY app.py /app/app.py
COPY templates /app/templates
COPY entrypoint.sh /app/entrypoint.sh

RUN chmod +x /app/entrypoint.sh

EXPOSE 8080

CMD ["/app/entrypoint.sh"]
