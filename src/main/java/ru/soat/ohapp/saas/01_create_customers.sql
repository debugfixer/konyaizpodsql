CREATE TABLE CUSTOMERS (
                           id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                           name          VARCHAR(50)  NOT NULL,
                           surname       VARCHAR(50)  NOT NULL,
                           age           INT          NOT NULL CHECK (age >= 0),
                           phone_number  VARCHAR(20)
);