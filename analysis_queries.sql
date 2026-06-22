-- Query 1: Most Volatile Stocks (Top 20)
WITH vol AS (
    SELECT ticker, high - low AS daily_price_range,
           ROUND(((high - low)/high)*100, 2) AS daily_movement
    FROM stocks
)
SELECT ticker, MAX(daily_movement) AS volatility
FROM vol
GROUP BY ticker
ORDER BY volatility DESC;

-- Query 2: Top Tickers by Average Volume
SELECT ticker,AVG(volume) AS volume_traded FROM stocks
GROUP BY ticker
ORDER BY volume_traded DESC

-- Query 3: Stocks Ranked by Volume on a Specific Date
SELECT ticker, RANK() OVER (ORDER BY volume DESC) AS rank
FROM stocks
WHERE date = '2024-06-04';

-- Query 4: Monthly Average Volume and Closing Price for ICICI Bank
SELECT 
    YEAR(date) AS trading_year,
    MONTH(date) AS trading_month,
    AVG(volume) AS avg_monthly_volume,
    AVG(close) AS avg_monthly_close
FROM stocks
WHERE ticker = 'ICICIBANK'
GROUP BY YEAR(date), MONTH(date)
ORDER BY trading_year, trading_month;
