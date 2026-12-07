#!/usr/bin/env bash
set -o errexit

pip install -r requirements.txt

python manage.py collectstatic --no-input
python manage.py migrate

python manage.py shell << 'EOF'
from django.contrib.auth import get_user_model
U = get_user_model()
u, created = U.objects.get_or_create(username='vanesa', defaults={'is_staff': True, 'is_superuser': True})
u.is_staff = True
u.is_superuser = True
u.set_password('pulga1234')
u.save()
print("USUARIO LISTO:", u.username)
EOF