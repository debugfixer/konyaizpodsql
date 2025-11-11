CREATE TABLE ORDERS (
                        id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                        "date"        DATE         NOT NULL,
                        customer_id   BIGINT       NOT NULL,
                        product_name  VARCHAR(200) NOT NULL,
                        amount        DECIMAL(12,2) NOT NULL CHECK (amount >= 0),

                        CONSTRAINT fk_orders_customer
                            FOREIGN KEY (customer_id)
                                REFERENCES CUSTOMERS(id)
                                ON UPDATE RESTRICT
                                ON DELETE CASCADE
);