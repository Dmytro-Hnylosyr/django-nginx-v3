namespace :nginx do
  desc "Upload Nginx configuration"
  task :upload_config do
    on roles(:app) do
      # Завантаження конфігурації на сервер
      upload! "config/nginx.conf", "#{shared_path}/nginx.conf"

      # Створення посилань на конфігурацію Nginx
      execute :sudo, "ln -nfs #{shared_path}/nginx.conf /etc/nginx/sites-available/django_nginx_v3"
      execute :sudo, "ln -nfs /etc/nginx/sites-available/django_nginx_v3 /etc/nginx/sites-enabled/django_nginx_v3"

      # Перевірка та перезавантаження Nginx
      execute :sudo, "nginx -t"
      execute :sudo, "systemctl reload nginx"
    end
  end
end

after "deploy:publishing", "nginx:upload_config"
