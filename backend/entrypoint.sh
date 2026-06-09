#!/bin/sh

# Exit immediately if a command exits with a non-zero status
set -e

echo "Waiting for PostgreSQL database to initialize..."
# Optional: Insert netcat loop here to wait for DB readiness if necessary

echo "Running Database Migrations..."
python manage.py migrate --noinput

echo "Collecting Static Assets..."
python manage.py collectstatic --noinput

# Start development server (or Gunicorn in production environment)
exec python manage.py runserver 0.0.0.0:8000