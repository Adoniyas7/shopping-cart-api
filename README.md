# Shopping Cart API

This is a simple Rails API for managing items and a shopping cart.

## Prerequisites

- Ruby (see `.ruby-version` file)
- Bundler
- Rails
- PostgreSQL (or your configured database)

## Setup Instructions

1.  **Clone the repository:**

    ```sh
    git clone https://github.com/Adoniyas7/
    cd shopping_cart_api
    ```

2.  **Install dependencies:**

    ```sh
    bundle install
    ```

3.  **Database Setup:**
    Create and migrate the database.
    ```sh
    rails db:create
    rails db:migrate
    ```

## How to Run the Test Suite

- **Run all tests:**

  ```sh
  bundle exec rspec
  ```

- **Run a single test file:**
  Provide the path to the spec file.
  ```sh
  bundle exec rspec spec/requests/items_spec.rb
  ```

## Running the Application

Start the Rails server:

```sh
rails s
```

The API will be available at `http://localhost:3000`.

## API Endpoints

You can test the endpoints using a tool like `curl` or Postman.

### Items

- **List all items**

  - `GET /api/items`
  - **Sample Request:**
    ```sh
    curl http://localhost:3000/api/items
    ```

- **Create a new item**
  - `POST /api/items`
  - **Sample Request:**
    ```sh
    curl -X POST http://localhost:3000/api/items \
      -H "Content-Type: application/json" \
      -d '{"item": {"name": "Book", "price": 15.99}}'
    ```

### Carts

- **List all carts**
  - `GET /api/carts`
  - **Sample Request:**
    ```sh
    curl http://localhost:3000/api/carts
    ```

### Cart Items

- **List items in a cart**

  - `GET /api/carts/:cart_id/cart_items`
  - **Sample Request:**
    ```sh
    curl http://localhost:3000/api/carts/1/cart_items
    ```

- **Add an item to a cart**

  - `POST /api/carts/:cart_id/cart_items`
  - **Sample Request:**
    ```sh
    curl -X POST http://localhost:3000/api/carts/1/cart_items \
      -H "Content-Type: application/json" \
      -d '{"cart_item": {"item_id": 1, "quantity": 2}}'
    ```

- **Remove an item from a cart**
  - `DELETE /api/carts/:cart_id/cart_items/:id`
  - **Sample Request:**
    ```sh
    curl -X DELETE http://localhost:3000/api/carts/1/cart_items/1
    ```
