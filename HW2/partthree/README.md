# Problem 3: Dockerized HTTP Server

This folder contains a simple HTTP server written in Python that tracks status changes via GET and POST requests, packaged inside a Docker container.

## API Endpoints
- GET /api/v1/status: Returns status 200 with JSON.
- POST /api/v1/status: Updates the global status and returns status 201.

## How to Run and Build
1. Build the Docker Image:
   sudo docker build -t my-http-server .
2. Run the Container:
   sudo docker run -d -p 8000:8000 --name status-app my-http-server

## Verification Outputs
curl http://localhost:8000/api/v1/status
curl -X POST -H "Content-Type: application/json" -d '{"status": "not OK"}' http://localhost:8000/api/v1/status
curl http://localhost:8000/api/v1/status
