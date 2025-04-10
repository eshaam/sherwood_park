# config valid for current version and patch releases of Capistrano
lock "~> 3.19.2"
ask :branch, `git rev-parse --abbrev-ref HEAD`.chomp

set :application, "sherwood_park"
set :repo_url, "git@github.com:eshaam/sherwood_park.git"
set :deploy_to, "/home/deploy/rails/#{fetch :application}"
set :rbenv_ruby, '3.2.6'
set :linked_files, %w{config/database.yml config/master.key}
set :linked_dirs, %w{log tmp/pids tmp/cache tmp/sockets vendor/bundle public/system}
set :puma_threads, [4, 16]
set :puma_workers, 0

namespace :deploy do
  desc 'Symlink uploads folder'
  task :symlink_uploads do
    on roles(:app) do
      # Symlink shared/uploads to current/uploads
      execute "ln -s #{shared_path}/public #{release_path}/public"
    end
  end
end


after 'deploy:published', 'deploy:symlink_uploads'
