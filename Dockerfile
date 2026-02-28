FROM ruby:3.2

RUN apt-get update -qq && \
    apt-get install -y nodejs sqlite3 build-essential

WORKDIR /app

# Configura bundler para instalar gems fora do /app
ENV BUNDLE_PATH=/gems
ENV BUNDLE_BIN=/gems/bin
ENV GEM_HOME=/gems
ENV PATH="/gems/bin:$PATH"

COPY Gemfile Gemfile.lock ./
RUN gem install bundler && bundle install

COPY . .

EXPOSE 3000

CMD ["bin/rails", "server", "-b", "0.0.0.0"]
