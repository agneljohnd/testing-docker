# Start from a box that already has Python 3.9
FROM python:3.9-slim

# Work inside a folder called /app in the box
WORKDIR /app

# Install the libraries first
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the code
COPY . .

# Start the game
CMD gunicorn --bind 0.0.0.0:${PORT:-8000} app:app
