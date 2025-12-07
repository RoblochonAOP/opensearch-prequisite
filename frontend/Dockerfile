FROM alpine:latest

# Install basic programs
RUN apk update && apk add \
    bash \
    npm \
    nodejs \
    curl \
    python3 \
    make \
    g++

# Creating workdir
WORKDIR /usr/src/app

# Installing app software and dependencies
RUN npm create vite@latest frontend -- --template react && npm install -g vite && cd frontend && npm install
WORKDIR frontend
COPY vite.config.js .

#Catching app
COPY App.jsx src

#Expose port
EXPOSE 5173

# Default command
CMD ["npm", "run", "dev"]