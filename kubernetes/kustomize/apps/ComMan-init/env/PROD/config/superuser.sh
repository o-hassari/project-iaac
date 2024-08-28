#!/bin/bash

python src/manage.py shell -c "from django.contrib.auth.models import User; exit(0) if User.objects.filter(is_superuser=True).exists() else exit(1)"
if [ $? -ne 0 ]; then
    echo "No superuser found. Creating one..."
    python src/manage.py createsuperuser --noinput --username admin --email admin@example.com
else
    echo "Superuser already exists."
fi