# Entity-Relationship Diagram (ERD)

This document provides a visual and tabular breakdown of the MySQL E-Commerce schema.

## Database Relationship Diagram

The following Mermaid diagram displays the tables, fields, types, keys, and their relationships.

```mermaid
erDiagram
    users {
        int id PK
        varchar username UK
        varchar email UK
        varchar password_hash
        varchar first_name
        varchar last_name
        varchar phone
        enum status
        timestamp created_at
        timestamp updated_at
    }

    roles {
        int id PK
        varchar name UK
        varchar description
        timestamp created_at
    }

    user_roles {
        int user_id PK, FK
        int role_id PK, FK
    }

    categories {
        int id PK
        int parent_id FK
        varchar name
        varchar slug UK
        text description
        timestamp created_at
        timestamp updated_at
    }

    products {
        int id PK
        int category_id FK
        varchar name
        varchar slug UK
        text description
        decimal price
        varchar sku UK
        int stock_quantity
        enum status
        timestamp created_at
        timestamp updated_at
    }

    product_images {
        int id PK
        int product_id FK
        varchar image_url
        boolean is_primary
        timestamp created_at
    }

    orders {
        int id PK
        int user_id FK
        enum order_status
        decimal total_amount
        text shipping_address
        text billing_address
        varchar payment_method
        enum payment_status
        timestamp created_at
        timestamp updated_at
    }

    order_items {
        int id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal unit_price
        decimal total_price
        timestamp created_at
    }

    payments {
        int id PK
        int order_id FK
        varchar payment_gateway
        varchar transaction_id UK
        decimal amount
        enum status
        timestamp created_at
    }

    reviews {
        int id PK
        int user_id FK
        int product_id FK
        tinyint rating
        text comment
        timestamp created_at
        timestamp updated_at
    }

    users ||--o{ user_roles : "has"
    roles ||--o{ user_roles : "assigns"
    categories ||--o{ products : "contains"
    categories ||--o{ categories : "parent of"
    products ||--o{ product_images : "has"
    products ||--o{ order_items : "ordered in"
    products ||--o{ reviews : "receives"
    users ||--o{ orders : "places"
    users ||--o{ reviews : "writes"
    orders ||--o{ order_items : "contains"
    orders ||--o| payments : "paid by"
```

## Tables & Description

### 1. `users`
- Stores user accounts and main profiles.
- `username` and `email` are unique keys for registration/login credentials.
- `status` restricts login capabilities (e.g. `suspended`).

### 2. `roles` & `user_roles`
- Standard Role-Based Access Control (RBAC).
- `user_roles` is a junction table mapping users to roles (Many-to-Many).

### 3. `categories`
- Stores categories with self-referencing hierarchy through `parent_id` (One-to-Many).
- Delete behavior: `ON DELETE SET NULL` on parent category deletion.

### 4. `products` & `product_images`
- `products` stores information, prices, and stock counts.
- `product_images` stores URLs of images, with a boolean flag `is_primary`.

### 5. `orders` & `order_items`
- `orders` stores status, total cost, address, and billing information.
- `order_items` maintains line item snapshots (quantity, price) at purchase time.

### 6. `payments`
- Connects one-to-one or one-to-many (in case of retry payments) with an order.
- Delete behavior: `ON DELETE RESTRICT` to protect financial transaction history.

### 7. `reviews`
- Holds product reviews (1 to 5 stars) given by users.
