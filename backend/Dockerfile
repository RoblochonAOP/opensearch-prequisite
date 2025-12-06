FROM alpine:latest

# Install basic programs
RUN apk update && apk add --no-cache \
    bash \
    python3 \
    py3-pip \
    py3-flask \
    py3-flask-cors

# Creating workdir
WORKDIR /usr/src/app

# Catching app
COPY backend.py .

EXPOSE 5000

# Default command
CMD ["python3", "backend.py"]