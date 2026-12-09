
namespace :django do
  desc "Install Python dependencies"
  task :install_dependencies do
    on roles(:app) do
      within release_path do
        execute "#{fetch(:python_path)} -m pip install -r requirements.txt"
      end
    end
  end

  desc "Run Django database migrations"
  task :migrate do
    on roles(:app) do
      within release_path do
        execute "#{fetch(:python_path)} manage.py migrate"
      end
    end
  end
  
  desc "Collect Django static files"
  task :collect_static do
    on roles(:app) do
      within release_path do
        execute "#{fetch(:python_path)} manage.py collectstatic --noinput"
      end
    end
  end
  
  desc "Restart Gunicorn"
  task :restart do
    on roles(:app) do
      execute :sudo, "systemctl restart gunicorn"
    end
  end
end

after "deploy:publishing", "django:restart"
after "deploy:updated", "django:install_dependencies"
after "django:install_dependencies", "django:migrate"
after "django:migrate", "django:collect_static"