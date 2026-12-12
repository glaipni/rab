
-- Запрос 1: Кроссоверы дешевле 6000 руб./сутки
SELECT brand, model, license_plate, daily_rate
FROM cars
WHERE car_class = 'suv' AND daily_rate < 6000
ORDER BY daily_rate ASC;

-- Запрос 2: Автомобили Toyota и BMW не старше 2020 года
SELECT brand, model, manufacture_year, car_class, daily_rate
FROM cars
WHERE brand IN ('Toyota', 'BMW') AND manufacture_year >= 2020
ORDER BY manufacture_year DESC;

-- Запрос 3: Клиенты, родившиеся после 1995 года, и их возраст
SELECT
    full_name,
    phone,
    birth_date,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, birth_date))::INT AS age
FROM clients
WHERE birth_date > '1995-12-31'
ORDER BY birth_date ASC;

-- Запрос 4: Все активные договоры аренды с указанием периода и пробега
SELECT
    rental_id,
    client_id,
    car_id,
    lower(rental_period) AS start_time,
    upper(rental_period) AS end_time,
    pickup_mileage
FROM rentals
WHERE status = 'active'
ORDER BY start_time ASC;


-- Запрос 5: Активные аренды с именами клиентов и автомобилями (JOIN 3 таблиц)
SELECT
    r.rental_id,
    c.full_name,
    car.brand || ' ' || car.model AS car_name,
    lower(r.rental_period) AS start_time,
    upper(r.rental_period) AS end_time
FROM rentals r
JOIN clients c ON r.client_id = c.client_id
JOIN cars car ON r.car_id = car.car_id
WHERE r.status = 'active'
ORDER BY start_time ASC;

-- Запрос 6: Статистика цен по классам автомобилей, где больше 3 машин (GROUP BY + HAVING)
SELECT
    car_class,
    COUNT(*) AS cars_count,
    MIN(daily_rate) AS min_rate,
    ROUND(AVG(daily_rate), 2) AS avg_rate,
    MAX(daily_rate) AS max_rate
FROM cars
GROUP BY car_class
HAVING COUNT(*) > 3
ORDER BY avg_rate DESC;

-- Запрос 7: Количество не отменённых аренд у каждого клиента, включая тех, у кого 0 (LEFT JOIN)
SELECT
    c.client_id,
    c.full_name,
    COUNT(r.rental_id) AS rentals_count
FROM clients c
LEFT JOIN rentals r
    ON c.client_id = r.client_id
   AND r.status <> 'cancelled'
GROUP BY c.client_id, c.full_name
ORDER BY rentals_count DESC, c.full_name ASC;


-- Запрос 8: Поиск свободных автомобилей на заданные даты (NOT EXISTS + TSRANGE)
SELECT car.car_id, car.brand, car.model, car.car_class, car.daily_rate
FROM cars car
WHERE NOT EXISTS (
    SELECT 1
    FROM rentals r
    WHERE r.car_id = car.car_id
      AND r.status <> 'cancelled'
      AND r.rental_period && '[2026-12-12 10:00:00, 2026-12-14 10:00:00)'::tsrange
)
ORDER BY car.daily_rate ASC;

-- Запрос 9: Полная стоимость каждой аренды (автомобиль + все доп. опции, все 5 таблиц + CTE)
WITH rental_days_calc AS (
    SELECT
        r.rental_id,
        r.client_id,
        r.car_id,
        r.status,
        GREATEST(
            1,
            CEIL(EXTRACT(EPOCH FROM (upper(r.rental_period) - lower(r.rental_period))) / 86400.0)
        )::INT AS days
    FROM rentals r
    WHERE r.status <> 'cancelled'
)
SELECT
    rd.rental_id,
    c.full_name,
    car.brand || ' ' || car.model AS car_name,
    rd.days,
    car.daily_rate * rd.days AS car_cost,
    COALESCE(SUM(eo.daily_price * ro.quantity), 0) * rd.days AS options_cost,
    (car.daily_rate + COALESCE(SUM(eo.daily_price * ro.quantity), 0)) * rd.days AS total_cost
FROM rental_days_calc rd
JOIN clients c ON rd.client_id = c.client_id
JOIN cars car ON rd.car_id = car.car_id
LEFT JOIN rental_options ro ON rd.rental_id = ro.rental_id
LEFT JOIN extra_options eo ON ro.option_id = eo.option_id
GROUP BY rd.rental_id, c.full_name, car.brand, car.model, rd.days, car.daily_rate
ORDER BY total_cost DESC;

-- Запрос 10: Выручка по классам автомобилей и их доля в общей выручке в % (VIEW + CTE + оконная функция)
WITH class_revenue AS (
    SELECT
        v.car_class,
        COUNT(*) AS completed_rentals,
        ROUND(AVG(v.rental_days), 1) AS avg_days,
        SUM(v.rental_days * car.daily_rate) AS revenue
    FROM v_rental_details v
    JOIN rentals r ON v.rental_id = r.rental_id
    JOIN cars car ON r.car_id = car.car_id
    WHERE v.status = 'completed'
    GROUP BY v.car_class
)
SELECT
    car_class,
    completed_rentals,
    avg_days,
    revenue,
    ROUND(revenue * 100.0 / SUM(revenue) OVER (), 2) AS revenue_share_pct
FROM class_revenue
ORDER BY revenue DESC;