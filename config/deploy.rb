lock "~> 3.20.1"
set :application, "django_nginx_v3"
set :repo_url, "https://github.com/Dmytro-Hnylosyr/django-nginx-v3.git"
set :branch, "main"
set :deploy_to, "/var/www/django_nginx_v3"
set :keep_releases, 5



set :python_path, "/var/www/django_nginx_v3/shared/venv/bin/python"