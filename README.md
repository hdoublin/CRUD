# Ruby on Rails REST API - Client Management

A Ruby on Rails API application for managing clients with filtering capabilities.

## Features

- **REST API Endpoints**: Full CRUD operations for clients
- **Filtering**: Filter clients by name and email
- **Validation**: Email format and presence validation
- **CORS Support**: Cross-origin resource sharing enabled
- **Simple Web Interface**: Basic HTML pages to view clients

## API Endpoints

### Clients API (`/api/v1/clients`)

- `GET /api/v1/clients` - List all clients
- `GET /api/v1/clients?name=john` - Filter by name (case-insensitive)
- `GET /api/v1/clients?email=gmail` - Filter by email (case-insensitive)
- `GET /api/v1/clients/:id` - Get specific client
- `POST /api/v1/clients` - Create new client
- `PUT /api/v1/clients/:id` - Update client
- `DELETE /api/v1/clients/:id` - Delete client

### Example API Usage

```bash
# Create a client
curl -X POST http://localhost:3000/api/v1/clients \
  -H "Content-Type: application/json" \
  -d '{
    "client": {
      "name": "John Doe",
      "email": "john@example.com",
      "phone": "+1234567890",
      "address": "123 Main St"
    }
  }'

# Get all clients
curl http://localhost:3000/api/v1/clients

# Filter clients by name
curl http://localhost:3000/api/v1/clients?name=john

# Filter clients by email
curl http://localhost:3000/api/v1/clients?email=gmail
```

## Setup Instructions

1. **Install Dependencies**
   ```bash
   bundle install
   ```

2. **Setup Database**
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

3. **Start Server**
   ```bash
   rails server
   ```

4. **Access Application**
   - Web Interface: http://localhost:3000
   - API Base URL: http://localhost:3000/api/v1

## CSS Bug Fix

The application includes a demonstration of a common CSS styling bug fix in the navigation component:

**Issue**: Navigation items were poorly aligned due to incorrect flexbox properties
**Solution**: Used `justify-content: center` with proper `gap` spacing for better alignment

## CI/CD Automation with GitHub Actions

### Automated Deployment Strategy

Here's how to set up automated deployment using GitHub Actions:

#### 1. GitHub Actions Workflow

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Production

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    
    services:
      postgres:
        image: postgres:13
        env:
          POSTGRES_PASSWORD: postgres
        options: >-
          --health-cmd pg_isready
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5

    steps:
    - uses: actions/checkout@v3
    
    - name: Set up Ruby
      uses: ruby/setup-ruby@v1
      with:
        ruby-version: 3.0.0
        bundler-cache: true
    
    - name: Setup Database
      env:
        RAILS_ENV: test
        DATABASE_URL: postgres://postgres:postgres@localhost:5432/test_db
      run: |
        bundle exec rails db:create
        bundle exec rails db:migrate
    
    - name: Run Tests
      env:
        RAILS_ENV: test
        DATABASE_URL: postgres://postgres:postgres@localhost:5432/test_db
      run: |
        bundle exec rspec
    
    - name: Run Security Audit
      run: |
        bundle exec bundle audit --update
    
    - name: Run Code Quality Checks
      run: |
        bundle exec rubocop

  deploy:
    needs: test
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'
    
    steps:
    - uses: actions/checkout@v3
    
    - name: Deploy to Heroku
      uses: akhileshns/heroku-deploy@v3.12.12
      with:
        heroku_api_key: ${{secrets.HEROKU_API_KEY}}
        heroku_app_name: "your-app-name"
        heroku_email: "your-email@example.com"
        
    - name: Run Database Migrations
      run: |
        heroku run rails db:migrate --app your-app-name
        
    - name: Notify Deployment
      uses: 8398a7/action-slack@v3
      with:
        status: ${{ job.status }}
        channel: '#deployments'
        webhook_url: ${{ secrets.SLACK_WEBHOOK }}
```

#### 2. Environment Setup

**Required Secrets in GitHub Repository:**
- `HEROKU_API_KEY`: Your Heroku API key
- `SLACK_WEBHOOK`: Slack webhook for notifications (optional)

#### 3. Deployment Stages

**Stage 1: Continuous Integration**
- Automated testing on every push/PR
- Code quality checks (RuboCop)
- Security audits (bundle-audit)
- Database migration testing

**Stage 2: Staging Deployment**
- Deploy to staging environment on develop branch
- Run integration tests
- Performance testing
- Manual QA approval

**Stage 3: Production Deployment**
- Deploy to production on main branch merge
- Zero-downtime deployment using Heroku
- Database migrations
- Health checks
- Rollback capability

#### 4. Additional Automation Features

**Monitoring & Alerts:**
```yaml
- name: Health Check
  run: |
    curl -f https://your-app.herokuapp.com/health || exit 1

- name: Performance Test
  run: |
    curl -w "@curl-format.txt" -o /dev/null -s https://your-app.herokuapp.com/api/v1/clients
```

**Automated Rollback:**
```yaml
- name: Rollback on Failure
  if: failure()
  run: |
    heroku rollback --app your-app-name
```

#### 5. Best Practices

1. **Environment Parity**: Use same Ruby version across all environments
2. **Database Migrations**: Always test migrations in staging first
3. **Feature Flags**: Use feature toggles for gradual rollouts
4. **Monitoring**: Set up application monitoring (New Relic, DataDog)
5. **Backup Strategy**: Automated database backups before deployments
6. **Security**: Regular dependency updates and security scans

#### 6. Alternative Deployment Platforms

**AWS ECS/Fargate:**
- Use AWS CLI in GitHub Actions
- Deploy containerized Rails app
- Auto-scaling capabilities

**DigitalOcean App Platform:**
- Simple git-based deployments
- Managed database services
- Built-in monitoring

**Railway/Render:**
- Git-based deployments
- Automatic HTTPS
- Easy environment management

This CI/CD setup ensures reliable, automated deployments with proper testing, monitoring, and rollback capabilities.

## Project Structure