# README

* Ruby version

ruby 3.3
rails 8.1.4

* System dependencies

Requires docker

* Configuration

docker compose up

* Database creation

docker compose exec web bundle exec rails db:create db:migrate db:seed

* Database initialization

docker compose exec web bundle exec rails db:seed

* How to run the test suite

docker compose run --rm web rails test

* Services (job queues, cache servers, search engines, etc.)

Client access: http://localhost:3000/

email: sandra@email.com  password: password123


Backoffice access: http://localhost:3000/backoffice

email: leila@salon.com   password: p123

* Deployment instructions

* ...
