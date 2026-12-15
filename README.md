## Blacknight Admin

An inventory and order management web application for Blacknight
Merchandise, a Surulere, Lagos-based bussiness specializing in
selling digital products within and outside Lagos.

## About

Blacknight Admin is a dashboard for managing inventory and orders.
Product stock counts are automatically kept in sync as orders move
through the system — no manual stock adjustments required for
normal order flow.

## Features

### Inventory management
- Supplier and Product records with full CRUD support

### Order management
- Order and OrderItem records with full CRUD support, enforcing
  business rules (e.g. items can only be modified on pending
  orders; shipped or delivered orders cannot be deleted)
- Order status transitions follow a defined state machine, which
  automatically keeps product stock counts in sync as orders move
  from pending through delivery or cancellation

### Order reports
- Reporting on order activity, including daily/weekly/monthly
  time-series data for order counts and revenue

### Returning order items
- Process returns for items in orders delivered within the past
  14 days

### Filtering and searching
- Search suppliers and products by name
- Filter products by supplier
- Filter orders by status and payment status
- Filter order items by order
- Search order items by product name

## Setting up locally

**Prerequisites:** Python 3.12+, Docker, `pip`

1. Clone the repo
   ```bash
      git clone https://github.com/blacknightadmin/blacknight-admin.git
      cd blacknight-admin
   ```

2. Start Postgres and Redis 
   ```bash
      docker compose up -d db redis 
   ```

4. Open a psql shell inside the Postgres container
   ```bash
      docker compose exec -it db psql -U postgres
   ```

5. Create a dedicated app user inside psql shell
   ```psql
      CREATE ROLE <db-user> WITH LOGIN PASSWORD '<db-password>' CREATEDB;
   ```

6. Create the app database
   ```psql
      CREATE DATABASE <db-name> OWNER <db-user>;
   ```

7. Grant the app user access
   ```psql
      GRANT ALL PRIVILEGES ON DATABASE <db-name> TO <db-user>;
   ```

8. Exit psql shell
   ```psql
      \q
   ```

   > Use the same `<db-user>`, `<db-password>`, and `<db-name>`
   > values throughout steps 4–8 and in `.env` below.

9. Create `.env` in the project root:
   ```env
      DATABASE_URL=postgresql+psycopg2://<db-user>:<db-password>@db:5432/<db-name>
      ADMIN_USERNAME=<your_choice>
      ADMIN_PASSWORD=<your_choice>
      SECRET_KEY=<your_choice>
      SESSION_COOKIE_AGE=300  # seconds before re-login is required
      REDIS_URL=redis://redis:6379
      RATE_LIMIT_VALUE="5/minute"
   ```
10. Build and start web app
   ```bash
      docker compose up -d web
   ```

11. Run migrations
   ```bash
    docker compose exec web alembic upgrade head
   ```

12. Create admin user
   ```bash
    docker compose exec web python seed_admin.py
   ```

13. *(optional)* Run tests locally 
   ```bash
    python3 -m venv .venv
    source .venv/bin/activate
    pip install -r requirements.txt
    pytest test/
   ```

14. Open `localhost:8000` in your web browser
