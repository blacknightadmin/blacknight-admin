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

**Prerequisites:** Python 3.12+, Docker, `uv`, `pip`

1. Clone the repo
   ```bash
      git clone https://github.com/blacknightadmin/blacknight-admin.git
      cd blacknight-admin
   ```

2. Create a virtual environment and activate it
   ```bash
      python3 -m venv .venv
      source .venv/bin/activate
   ```

3. Install dependencies
   ```bash
      pip install -r requirements.txt
   ```

4. Start Postgres and Redis
   ```bash
      docker compose up -d db redis
   ```

5. Find the name of the postgres container
   ```bash
      docker compose ps 
   ```

6. Run psql command inside postgres container
   ```bash
      docker exec -it blacknight-db-1 psql -U postgres
   ```

7. Create a dedicated app user inside psql shell
   ```psql
      CREATE ROLE <db-user> WITH LOGIN PASSWORD '<db-password>' CREATEDB;
   ```

8. Create the app database
   ```psql
      CREATE DATABASE <db-name> OWNER <db-user>;
   ```

9. Grant the app user access
   ```psql
      GRANT ALL PRIVILEGES ON DATABASE <db-name> TO <db-user>;
   ```

10. Exit psql shell
   ```psql
      \q
   ```

11. Create `.env` in the project root:
   ```env
      DATABASE_URL=postgresql+psycopg2://<db-user>:<db-password>@localhost:5433/<db-name>
      ADMIN_USERNAME=<your_choice>
      ADMIN_PASSWORD=<your_choice>
      SECRET_KEY=<your_choice>
      SESSION_COOKIE_AGE=300  # seconds before re-login is required
      REDIS_URL=redis://localhost:6379
      RATE_LIMIT_VALUE="5/minute"
   ```

12. Run migrations
   ```bash
    alembic upgrade head
   ```

13. Create admin user
   ```bash
    python seed_admin.py
   ```

14. Run tests *(optional)*
   ```bash
    pytest test/
   ```

15. Run the app
   ```bash
      uv run fastapi dev
   ```
