-- ============================================================================
-- Pagila Movie Rental Database - Exploratory & Analytical SQL Queries
-- Database Engine: PostgreSQL
-- Author: Aditya Moharil
-- ============================================================================

-- 0. Database Verification: Check Record Counts Across Core Tables
SELECT 
    (SELECT COUNT(*) FROM film) AS total_films,
    (SELECT COUNT(*) FROM customer) AS total_customers,
    (SELECT COUNT(*) FROM rental) AS total_rentals,
    (SELECT COUNT(*) FROM payment) AS total_payments;


-- ============================================================================
-- LEVEL 1: FILTERING, SORTING & AGGREGATIONS
-- ============================================================================

-- Q1. High-Value PG-13 Movies
-- List titles, ratings, rental rates, and runtimes of PG-13 films priced > $2.99,
-- ordered from longest to shortest duration.
SELECT 
    title,
    rating,
    rental_rate,
    length
FROM film
WHERE rental_rate > 2.99
  AND rating = 'PG-13'
ORDER BY length DESC;


-- Q2. Replacement Cost Summary by MPA Rating
-- Calculate average replacement cost and total film count per rating category.
SELECT 
    rating, 
    ROUND(AVG(replacement_cost), 2) AS average_replacement_cost,
    COUNT(*) AS total_films
FROM film
GROUP BY rating
ORDER BY rating;


-- Q3. Active Customers by Store
-- Count active customers (activebool = true) registered at each store.
SELECT 
    store_id, 
    COUNT(*) AS active_customers
FROM customer
WHERE activebool = true
GROUP BY store_id
ORDER BY store_id;


-- ============================================================================
-- LEVEL 2: MULTI-TABLE JOINS & GROUPING
-- ============================================================================

-- Q4. Top 5 Customers by Total Revenue
-- Join customer and payment tables to identify the highest-spending customers.
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    ROUND(SUM(p.amount), 2) AS total_spend
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spend DESC
LIMIT 5;


-- Q5. Film Catalog Count by Genre Category
-- Chain joins across category, film_category, and film to count movies per genre.
SELECT 
    c.name AS category_name,
    COUNT(f.film_id) AS total_films
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
GROUP BY c.name
ORDER BY total_films DESC;


-- Q6. Top 10 Most Frequent Actors
-- Identify the top 10 actors by total number of film appearances.
SELECT 
    a.actor_id,
    a.first_name || ' ' || a.last_name AS actor_name,
    COUNT(fa.film_id) AS total_films
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY total_films DESC
LIMIT 10;


-- Q7. Unrented Inventory Audit (LEFT JOIN + IS NULL)
-- Check for any physical inventory copies that have never been rented out.
SELECT 
    i.inventory_id,
    i.film_id,
    i.store_id
FROM inventory i
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL;


-- ============================================================================
-- LEVEL 3: DATE TRUNCATION, CTEs & WINDOW FUNCTIONS
-- ============================================================================

-- Q8. Monthly Revenue Trend
-- Aggregate total payment revenue by calendar month in chronological order.
SELECT 
    DATE_TRUNC('month', payment_date) AS payment_month,
    ROUND(SUM(amount), 2) AS total_revenue
FROM payment
GROUP BY payment_month
ORDER BY payment_month ASC;


-- Q9. Longest Film(s) per Category (CTE + DENSE_RANK Window Function)
-- Rank movies within each category by runtime and filter for rank #1 (including ties).
WITH ranked_category_films AS (
    SELECT 
        c.name AS category_name,
        f.title,
        f.length,
        DENSE_RANK() OVER (
            PARTITION BY c.category_id 
            ORDER BY f.length DESC
        ) AS length_rank
    FROM category c
    JOIN film_category fc ON c.category_id = fc.category_id
    JOIN film f ON fc.film_id = f.film_id
)
SELECT 
    category_name,
    title,
    length
FROM ranked_category_films
WHERE length_rank = 1
ORDER BY category_name, title;


-- Q10. Cumulative Customer Spend Running Total (Window Frame)
-- Calculate a step-by-step running total of payments over time for customer_id = 1.
SELECT 
    payment_id, 
    payment_date, 
    amount,
    SUM(amount) OVER (
        ORDER BY payment_date 
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM payment
WHERE customer_id = 1
ORDER BY payment_date;
