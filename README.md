# Assistly AI

A multi-tenant sales and order assistant for Pakistani e-commerce businesses. This repository is the existing Rails application, upgraded in place as part of KAN-13.

## Runtime

- Ruby 3.4.13
- Rails 8.1.4.1
- PostgreSQL is the target application database. Database configuration remains unchanged in this ticket and is handled by KAN-34.
- The current `config/database.yml` still points to SQLite until KAN-34 is completed.
- JavaScript uses Importmap with Turbo; Node and Yarn are not required for the current frontend setup. Bootstrap and Stimulus setup is tracked in KAN-14.

## Setup

From a new terminal in the project directory, RVM reads `.ruby-version` automatically. If an already-open terminal still uses an older Ruby, refresh it once with `rvm use .`. Confirm the selected tools, then install dependencies and start Rails:

```sh
ruby -v
bundle -v
bundle install
bin/rails server
```

`bin/setup` remains the local setup helper; it may prepare the current SQLite database. Do not use it as a substitute for the PostgreSQL configuration work in KAN-34.

## Tests

The repository currently uses Rails' Minitest scaffold:

```sh
bin/rails test
```

RSpec setup is tracked separately and is not part of KAN-13.

## KAN-13 upgrade notes

- Replaced Rails 6.1.1 / Ruby 2.7.2 declarations with Rails 8.1.4.1 / Ruby 3.4.13.
- Replaced the Webpacker and Turbolinks entry points with Importmap and Turbo.
- Preserved Active Storage browser initialization through its Rails-provided ES module.
- Removed Spring because the previous `bin/rails` Spring shim failed before Rails could boot.
- Kept the existing SQLite database configuration unchanged; PostgreSQL migration is out of scope for this ticket.
- `Gemfile.lock` records the resolved dependency set. Do not commit credentials, local environment files, or other secrets.

### KAN-13 verification

- `bundle check`: passed.
- `bin/rails -v`: Rails 8.1.4.1.
- Rails runner boot check: passed; reports the Asia/Karachi time zone and existing SQLite adapter.
- `bin/rails zeitwerk:check`: passed.
- `bin/rails assets:precompile`: passed, including the Importmap, Turbo, and Active Storage assets.
- `bin/rails test`: 0 tests discovered, 0 assertions. The test scaffold currently provides no regression coverage.
