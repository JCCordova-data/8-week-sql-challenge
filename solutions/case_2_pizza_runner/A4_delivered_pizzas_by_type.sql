-- How many of each type of pizza was delivered? 

SELECT
    pn.pizza_name,
    COUNT(*) AS total_pizzas_delivered
FROM pizza_runner.customer_orders AS co
JOIN pizza_runner.pizza_names AS pn ON pn.pizza_id = co.pizza_id
JOIN pizza_runner.runner_orders AS ro ON ro.order_id = co.order_id
WHERE ro.cancellation NOT LIKE '%Cancellation%' OR ro.cancellation IS NULL
GROUP BY pn.pizza_name
ORDER BY pn.pizza_name