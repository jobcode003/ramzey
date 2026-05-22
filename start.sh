#!/bin/bash
# start.sh

# Exit immediately if a command exits with a non-zero status
set -e

# Run database migrations
echo "Running migrations..."
python manage.py migrate

# Start Gunicorn server
echo "Starting Gunicorn server..."
exec gunicorn ramsey_project.wsgi:application --bind 0.0.0.0:8000
