/*
    Customer Behaviour Analysis
    Database Setup Script

    Purpose:
    - Create the customer_behaviour database if it does not exist
    - Create the dbo.customer table used for SQL analysis

    Notes:
    - This version is simplified for GitHub readability and project setup.
    - The data itself is loaded from the cleaned Python notebook workflow.
*/

IF DB_ID('customer_behaviour') IS NULL
BEGIN
    CREATE DATABASE customer_behaviour;
END;
GO

USE customer_behaviour;
GO

IF OBJECT_ID('dbo.customer', 'U') IS NOT NULL
BEGIN
    DROP TABLE dbo.customer;
END;
GO

CREATE TABLE dbo.customer (
    customer_id              BIGINT,
    age                      BIGINT,
    gender                   VARCHAR(50),
    item_purchased           VARCHAR(100),
    category                 VARCHAR(100),
    purchase_amount          BIGINT,
    location                 VARCHAR(100),
    size                     VARCHAR(20),
    color                    VARCHAR(50),
    season                   VARCHAR(20),
    review_rating            FLOAT,
    subscription_status      VARCHAR(20),
    shipping_type            VARCHAR(50),
    discount_applied         VARCHAR(10),
    previous_purchases       BIGINT,
    payment_method           VARCHAR(50),
    frequency_of_purchases   VARCHAR(50),
    age_group                VARCHAR(50),
    purchase_frequency_days  BIGINT
);
GO
