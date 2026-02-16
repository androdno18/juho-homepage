# Student Portfolio Homepage (Rails 8)

Portfolio site for an aspiring developer with:

- Main page with key history entries
- Searchable portfolio list
- Profile photo display
- Admin page for portfolio CRUD
- Portfolio sharing via URL and file upload
- Docker deployment support

## Local setup

```bash
bin/rails db:prepare
bin/rails db:seed
bin/rails server
```

Open `http://localhost:3000`.

Admin page: `http://localhost:3000/admin/portfolios`

Default admin credentials:

- Username: `admin`
- Password: `password`

Set environment variables in production:

- `ADMIN_USERNAME`
- `ADMIN_PASSWORD`

## Run tests

```bash
bin/rails test
```

## Docker deployment

Build and run with Docker:

```bash
docker build -t juho-homepage .
docker run -p 3000:80 -e RAILS_MASTER_KEY=$(cat config/master.key) juho-homepage
```

Or with Compose:

```bash
RAILS_MASTER_KEY=$(cat config/master.key) docker compose up --build
```
