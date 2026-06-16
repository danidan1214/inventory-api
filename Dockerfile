FROM ruby:3.2.2-slim AS builder

RUN apt-get update && apt-get install -y build-essential libpq-dev git curl && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY Gemfile Gemfile.lock* ./
RUN bundle install --without development test

COPY . .

EXPOSE 3000
CMD ["rails", "server", "-b", "0.0.0.0"]
