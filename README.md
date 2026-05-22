# Signup Funnel

Rails 7 conversion funnel app with SQLite, RSpec, Capybara, HAML, and plain CSS (no Tailwind/Bootstrap).

## Requirements

- Ruby **3.1+** (see `.ruby-version`)
- Bundler
- Chrome (for Capybara system specs with Selenium)

## Setup

```bash
# Install Ruby 3.3+ if needed (macOS with Homebrew)
brew install ruby rbenv ruby-build
rbenv install 3.3.6
rbenv local 3.3.6

gem install bundler
bundle install
bin/setup
```

## Development

```bash
bin/rails server
```

Open [http://localhost:3000](http://localhost:3000).

## Testing

```bash
bundle exec rspec
```

Feature specs use Capybara. JavaScript examples use headless Chrome (`selenium-webdriver`).

## Stack

| Layer      | Choice                          |
|-----------|----------------------------------|
| Framework | Rails 7.2                       |
| Database  | SQLite3                         |
| Views     | HAML (`haml-rails`)             |
| Tests     | RSpec + Capybara                |
| CSS       | Plain `application.css` (Propshaft) |
| JS        | Importmap + Turbo + Stimulus    |

## Project layout

- `app/views/` — HAML templates (generators default to HAML)
- `app/assets/stylesheets/application.css` — global styles; add funnel-step CSS here or in new files
- `spec/features/` — Capybara feature specs
- `spec/requests/` — request specs

## Next steps

1. Add funnel models (e.g. `Funnel`, `Step`, `Lead`)
2. Build multi-step signup flows with controllers and partials
3. Track conversions with events or a simple analytics table
