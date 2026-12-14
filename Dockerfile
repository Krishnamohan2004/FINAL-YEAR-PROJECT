# syntax=docker/dockerfile:1

# Use a slim Python image
FROM python:3.11-slim

# Install system dependencies required by OpenCV
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libgl1 \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender1 \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code and files
COPY "smart vote.py" .
COPY "smart vote _web.py" .
COPY haarcascade_frontalface_default.xml .

# Create voter_images directory (user will mount their images here)
RUN mkdir -p voter_images

# Default command to run the voting script
# Note: For GUI display, use X11 forwarding: docker run -e DISPLAY=$DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix
CMD ["python", "smart vote.py"]
