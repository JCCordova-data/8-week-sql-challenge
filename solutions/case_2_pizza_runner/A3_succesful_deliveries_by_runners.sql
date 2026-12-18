-- How many successful orders were delivered by each runner? 

SELECT ro.runner_id, COUNT(*) AS successful_orders
FROM pizza_runner.runner_orders AS ro
WHERE ro.cancellation NOT LIKE '%Cancellation%' OR ro.cancellation IS NULL
GROUP BY ro.runner_id
ORDER BY ro.runner_id