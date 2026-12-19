-- CUSTOMERS TABLE
CREATE TABLE customers(
    customer_id INT UNSIGNED PRIMARY KEY,
    city VARCHAR(50) NOT NULL,
    signup_date DATE NOT NULL
);

-- STORES TABLE
CREATE TABLE stores(
    store_id INT UNSIGNED PRIMARY KEY,
    city VARCHAR(50) NOT NULL
);

-- PROMOTIONS TABLE
CREATE TABLE promotions(
    promotion_id INT UNSIGNED PRIMARY KEY,
    discount INT UNSIGNED NOT NULL CHECK (discount >= 0)
);

-- CATEGORIES TABLE
CREATE TABLE categories(
    category_id INT UNSIGNED PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

-- SUPPLIERS TABLE
CREATE TABLE suppliers(
    supplier_id INT UNSIGNED PRIMARY KEY,
    country VARCHAR(50) NOT NULL
);

-- PRODUCTS TABLE
CREATE TABLE products(
    product_id INT UNSIGNED PRIMARY KEY,
    category_id INT UNSIGNED NOT NULL,
    supplier_id INT UNSIGNED NOT NULL,
    price INT UNSIGNED NOT NULL,

    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id) REFERENCES categories(category_id),

    CONSTRAINT fk_products_suppliers
        FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- ORDERS TABLE
CREATE TABLE orders(
    order_id INT UNSIGNED PRIMARY KEY,
    customer_id INT UNSIGNED NOT NULL,
    store_id INT UNSIGNED NOT NULL,
    order_date DATE NOT NULL,
    promotion_id INT UNSIGNED NOT NULL,

    CONSTRAINT fk_order_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),

    CONSTRAINT fk_order_store
        FOREIGN KEY (store_id) REFERENCES stores(store_id),
    
    CONSTRAINT fk_order_promotion
        FOREIGN KEY (promotion_id) REFERENCES promotions(promotion_id)
);

-- ORDER_ITEMS TABLE
CREATE TABLE order_items(
    order_item_id INT UNSIGNED PRIMARY KEY,
    order_id INT UNSIGNED NOT NULL,
    product_id INT UNSIGNED NOT NULL,
    qty INT UNSIGNED NOT NULL CHECK (qty > 0),
    price INT UNSIGNED NOT NULL CHECK (price > 0),

    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    
    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- RETURNS TABLE
CREATE TABLE returns(
    return_id INT UNSIGNED PRIMARY KEY,
    order_item_id INT UNSIGNED NOT NULL,
    refund INT UNSIGNED NOT NULL CHECK (refund > 0),

    CONSTRAINT fk_returns_order_items
        FOREIGN KEY (order_item_id) REFERENCES order_items(order_item_id)
);
