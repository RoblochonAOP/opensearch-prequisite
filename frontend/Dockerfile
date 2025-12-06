FROM alpine:latest

# Install basic programs
RUN apk update && apk add \
    bash \
    npm \
    nodejs

# Creating workdir
WORKDIR /usr/src/app

RUN nmp install
RUN npm install -g vite
# Catching app
#COPY backend.py .

# Default command
CMD ["python3", "backend.py"]