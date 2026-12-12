USE restaurant;
-- Tables 
SELECT * FROM customers;

SELECT * FROM orders;

SELECT * FROM reviews;

-- LEVEL - 1 BASIC SQL
--  Q1.Display all restaurants.
SELECT * FROM restaurant.dataset; 

-- Q2.Selecting specific columns,Restaurant_Name,City,Cuisine,Rating
 SELECT Restaurant_Name,City,Cuisine,Rating FROM dataset;
 
 -- Q3.Display all unique cities.
 SELECT DISTINCT city FROM dataset;
 
 -- Q4.Display all unique cuisines.
 SELECT DISTINCT Cuisine FROM dataset;
 
 
 -- Q4.Find restaurants with a rating greater than 4.
 SELECT * FROM dataset WHERE rating >4;
 
 
--  Q5.Rating Less Than 3
SELECT * FROM dataset WHERE rating < 3;


--  Q6. Cost Greater Than ₹2,000
SELECT * FROM dataset WHERE Approx_Cost_for_Two > 2000;


-- Q7.Delivery Time Less Than 30 Minutes
SELECT * FROM dataset WHERE Delivery_Time_Min <30;


-- Q8.Find restaurants that offer online ordering.
SELECT * FROM dataset where Online_Order = "yes";


-- Q9. Find restaurants that allow table booking.
SELECT * FROM dataset where Table_Booking = "yes";


-- LEVEL 2 — SORTING & FILTERING
-- Q11.Find the 10 highest-rated restaurants.
 SELECT * FROM dataset ORDER BY Rating DESC LIMIT 10;
 
 
 -- Q12.Find the 10 lowest-rated restaurants.
 SELECT * FROM dataset ORDER BY Rating ASC LIMIT 10;
 
 
 -- Q13. Find the 10 restaurants with the highest number of votes.
 SELECT * FROM dataset ORDER BY Votes DESC LIMIT 10;
 
 
 -- Q14. Find restaurants where:Rating is greater than 4 AND Votes are greater than 1,000
 SELECT * FROM dataset WHERE Rating > 4 AND Votes >1000;
 
 
 -- Q15.Find restaurants that are located in Bangalore OR Delhi.
 SELECT * FROM dataset WHERE  City ="Bangalore" OR City = "Delhi";
 
 
 -- Q16.Find restaurants located in Bangalore, Delhi, or Mumbai.
 SELECT * FROM dataset WHERE City IN ("Bangalore", "Delhi","Mumbai");
 
 
 -- Q.17 Find restaurants where the rating is between 3.5 and 4.5.
 SELECT * FROM dataset WHERE Rating BETWEEN 3.5 AND 4.5;
 
 
 --  LEVEL 3 — AGGREGATE FUNCTIONS
 -- Q18.How many restaurants are there in the dataset?
 SELECT COUNT(*) AS Total_restaurants FROM dataset;
 
 
 -- Q19.How many restaurants have a rating greater than 4?
 SELECT COUNT(*) AS restaurant_rating  FROM dataset WHERE Rating > 4;
 
 
 -- Q.20 How many restaurants offer online ordering?
 SELECT COUNT(*) AS total_online_rest FROM dataset WHERE Online_Order ="yes";
 
 
 -- Q.21 How many restaurants allow table booking?
 SELECT COUNT(*) AS rest_table_booking FROM dataset WHERE Table_Booking ="yes";
 
 
 -- Q.22 What is the average rating of all restaurants?
 SELECT AVG(Rating) AS average_rating FROM dataset;
 
 
 -- Q.23 What is the average approximate cost for two people?
 SELECT AVG(Approx_Cost_for_Two) AS Average_cost FROM dataset;
 
 
 -- Q.24 What is the average delivery time?
 SELECT AVG(Delivery_Time_Min) AS avg_delvry_time FROM dataset;
 
 
 -- Q.25 What is the highest restaurant rating in the dataset?
 SELECT MAX(Rating) AS highest_rating FROM dataset;
 
  
-- Q.26 What is the lowest restaurant rating in the dataset?
SELECT MIN(Rating) AS MIN_RATING FROM dataset ;


-- Q.27 What is the total number of votes received by all restaurants?
SELECT SUM(Votes) AS total_votes FROM dataset;


-- LEVEL 4 — GROUP BY
-- Q.28 How many restaurants are there in each city?
SELECT city,COUNT(*) AS rest_by_city FROM dataset GROUP BY city;


-- Q.29 How many restaurants are there for each cuisine?
SELECT cuisine,COUNT(*) AS rest_by_cuisine FROM dataset GROUP BY cuisine;



-- Q.30 How many restaurants are there for each restaurant type?
SELECT restaurant_type, COUNT(*) AS total_rest FROM dataset GROUP BY restaurant_type;


-- Q.31 What is the average rating for each city?
SELECT city,AVG(Rating) AS city_avg FROM dataset GROUP BY city ;


-- Q32.What is the average rating for each cuisine?
SELECT cuisine,AVG(rating) AS cuisine_avg_rating FROM dataset GROUP BY cuisine;


-- Q.33 What is the total number of votes for each city?
SELECT city ,SUM(Votes) AS total_votes_city FROM dataset GROUP BY city;


-- Q.34. How many restaurants offer online ordering in each city?
SELECT city,Online_Order,COUNT(*) as online_orders_rest FROM dataset WHERE Online_Order ="yes" GROUP BY city;


 -- Q.35 .How many restaurants allow table booking in each city?
 SELECT city,COUNT(*) AS totalrest_allow_table_booking FROM dataset WHERE Table_Booking ="YES" GROUP BY city;
 
 
 -- Q.36 For each city, display:Number of restaurants,Average rating,Average cost for two,Average delivery time
 SELECT city ,AVG(Rating)AS rating_avg ,AVG(Approx_Cost_for_Two) AS avg_cost,
 AVG(Delivery_Time_Min),COUNT(*) AS no_of_rests FROM dataset GROUP BY city;
 
 
 
 -- LEVEL 5 — HAVING
 -- Q.37 Find cities that have more than 100 restaurants.
 SELECT city,COUNT(*) AS total_rest FROM dataset GROUP BY city HAVING COUNT(*)>100;
 
 
 -- Q.38 Find cuisines that have more than 100 restaurants.
 SELECT cuisine ,COUNT(*) AS total_rest FROM dataset GROUP BY cuisine HAVING COUNT(*) > 100;
 
 
 -- Q.39 Find cities where the average rating is greater than 3.
 SELECT city ,AVG(Rating) AS avg_rating  FROM dataset GROUP BY city HAVING AVG(Rating)>3;
 
 
 -- Q.40 Find cities where the average delivery time is less than 40 minutes.
 SELECT city , AVG(Delivery_Time_Min) AS avg_delivery_time FROM dataset GROUP BY city HAVING AVG(Delivery_Time_Min) <40;
 
 
 
 -- Q.41 Find cities where the total votes are greater than 10,000.
 SELECT city,SUM(Votes) AS Total_votes FROM dataset GROUP BY city HAVING SUM(Votes) >10000;
 
 
 -- Q.42 Find cities that:Have restaurants with rating greater than 4 And have more than 50 such restaurants
 SELECT city ,Rating,COUNT(*) AS total_rest FROM dataset WHERE  Rating>4 GROUP BY city,Rating HAVING COUNT(*) >50;
 
 
 
 -- Q.43 Find cities where:Number of restaurants > 100 Average rating > 3.5 Average delivery time < 50 minutes
 SELECT city, AVG(Rating) AS avg_rating , AVG(Delivery_Time_Min) AS avg_delivery_time ,COUNT(*) AS total_rest FROM dataset 
 GROUP BY city HAVING AVG(Rating)>3.5 AND  AVG(Delivery_Time_Min)<10 AND COUNT(*)>100;
 
 
 
 --  LEVEL 6 — CASE WHEN
 -- Q.44 Create a new column called Rating_Category:Rating ≥ 4.5 → Excellent,Rating ≥ 4.0 → Very Good,Rating ≥ 3.0 → Good,
 -- Rating < 3.0 → Poor
 SELECT Restaurant_Name,Rating ,CASE 
 WHEN Rating >= 4.5 THEN 'Excellent'
 WHEN Rating >=4 THEN 'Very Good'
 WHEN Rating >=3 THEN 'Good'
 ELSE 'Poor'
 END AS Rating_Category FROM dataset;
 
 
 
 -- Q.45 How many restaurants are in each rating category?
 SELECT case
WHEN Rating >= 4.5 THEN 'Excellent'
 WHEN Rating >=4 THEN 'Very Good'
 WHEN Rating >=3 THEN 'Good'
 ELSE 'Poor'
 END AS Rating_Category,
 COUNT(*) AS total_rest  FROM dataset
 
 GROUP BY
 CASE
 WHEN Rating >= 4.5 THEN 'Excellent'
 WHEN Rating >=4 THEN 'Very Good'
 WHEN Rating >=3 THEN 'Good'
 ELSE 'Poor'
 END;
 
 
 
 -- Q.46 Create a Delivery_Category:≤ 30 minutes → Fast,31–60 minutes → Moderate,60 minutes → Slow
 SELECT Restaurant_Name,Delivery_Time_Min, CASE 
 WHEN Delivery_Time_Min <=30 THEN 'Fast'
 WHEN Delivery_Time_Min <=60 THEN 'Moderate'
 ELSE 'Slow'
 END AS Delivery_Category  FROM dataset;


-- Q.47 Find the number of restaurants in each delivery category.
SELECT case
 WHEN Delivery_Time_Min <=30 THEN 'Fast'
 WHEN Delivery_Time_Min <=60 THEN 'Moderate'
 ELSE 'Slow'
 END AS delivery_category,
 COUNT(*) AS total_rest FROM dataset 
 GROUP BY 
 case 
 WHEN Delivery_Time_Min <=30 THEN 'Fast'
 WHEN Delivery_Time_Min <=60 THEN 'Moderate'
 ELSE 'Slow'
 END;
 
 
 -- Q.48 Create an Engagement_Category based on Votes: Votes ≥ 5,000 → High,Votes ≥ 1,000 → Medium,Votes < 1,000 → Low
 SELECT Restaurant_Name,Location, CASE 
 WHEN Votes >= 5000 THEN 'High_votes'
 WHEN Votes >=1000 THEN 'medium_votes'
 WHEN Votes <1000 THEN 'Low' END AS Engagement_Category FROM dataset;
 
 
 -- Q.49 Find the number of restaurants in each engagement category.
 SELECT case 
WHEN Votes >= 5000 THEN 'High_votes'
WHEN Votes >=1000 THEN 'medium_votes'
WHEN Votes <1000 THEN 'Low' 
END AS Engagement_category ,
COUNT(*) AS total FROM dataset
GROUP BY 
case 
WHEN Votes >= 5000 THEN 'High_votes'
WHEN Votes >=1000 THEN 'medium_votes'
WHEN Votes <1000 THEN 'Low'
END;

 
-- Q. 50 Create a Value_Category:A restaurant is High Value when:Rating ≥ 4 AND cost for two ≤ ₹1,500
-- Otherwise:Regular
SELECT Restaurant_Name,City,Rating,Approx_Cost_for_Two,case 
WHEN Rating >= 4 AND  
Approx_Cost_for_Two <=1500 THEN 'High_value'
ELSE 'Regular' END AS Value_Category
FROM dataset;


-- Q.51 Create a category:Rating ≥ 4 AND delivery time ≤ 30 → Fast & Highly Rated Otherwise → Other
SELECT Restaurant_Name,City,Rating,Delivery_Time_Min,case
WHEN Rating>=4 AND Delivery_Time_Min <=30 THEN 'Fast & Highly Rated'
ELSE 'other' 
END AS category
FROM dataset;


-- Q.52 Create a Performance_Category:Rating ≥ 4.5 AND Votes ≥ 5,000 → Excellent Performer,Rating ≥ 4 AND Votes ≥ 1,000 → Good Performer
-- Otherwise → Average_Performer
SELECT Restaurant_Name,Rating,Votes,case 
WHEN Rating>=4.5 AND Votes>=5000 THEN 'Excellent Performer'
WHEN Rating>=4 AND Votes>=1000 THEN 'Good Performer'
ELSE 'Average_performer'
END AS Performance_Categorty
FROM dataset;


-- Q.53 Create a Cost_Category:≤ ₹500 → Budget,₹501–₹1,500 → Moderate,₹1,501–₹2,500 → Expensive,₹2,500 → Premium
SELECT Approx_Cost_for_Two,case
WHEN Approx_Cost_for_Two <= 500 THEN 'Budget'
WHEN Approx_Cost_for_Two BETWEEN 501 AND 1500 THEN 'Moderate'
WHEN Approx_Cost_for_Two BETWEEN 1501 AND 2500 THEN 'Expensive'
ELSE 'premium'
END AS Cost_Category 
FROM dataset;


-- Q.54 find:How many Premium restaurants have a rating greater than 4?
SELECT COUNT(*) AS high_rated_restaurants FROM (SELECT Rating,
case
WHEN Approx_Cost_for_Two <= 500 THEN 'Budget'
WHEN Approx_Cost_for_Two BETWEEN 501 AND 1500 THEN 'Moderate'
WHEN Approx_Cost_for_Two BETWEEN 1501 AND 2500 THEN 'Expensive'
ELSE 'premium'
END AS Cost_Category  FROM dataset)AS cost
WHERE Cost_Category='premium' AND Rating >4;



-- Q.55 Find:How many Fast restaurants have a rating greater than 4?

SELECT  COUNT(*) AS total_rest FROM (SELECT Restaurant_Name,Rating , case
 WHEN Delivery_Time_Min <=30 THEN 'Fast'
 WHEN Delivery_Time_Min <=60 THEN 'Moderate'
 ELSE 'Slow'
 END AS Delivery_Category  FROM dataset) AS delivery_Time
 WHERE Delivery_Category='Fast' AND Rating>4;
 
 
 
 --  LEVEL 7 — String Functions & Conditional Aggregation
 -- Q.56 Display Restaurant Name, City, Cuisine and combine them into Restaurant_Info.
 SELECT Restaurant_Name, City, Cuisine ,concat('Restaurant_Name','-','City','-','Cuisine')AS Restaurant_Info FROM dataset;
 
 
 
 -- Q.57 Display all CITY names in uppercase.
 SELECT Restaurant_NameUPPER(City) AS cities  FROM dataset;
 
 
 
 -- Q.58 Restaurant names in lowercase
 SELECT Restaurant_Name,LOWER(Location) as lower_location FROM dataset;
 
 
 
 -- Q.59 Number of characters in restaurant name
 SELECT Restaurant_Name,LENGTH(Restaurant_Name) AS total_char FROM dataset;
 
 
 -- Q.60 Find restaurants whose name contains the word "Cafe".
 SELECT * FROM dataset WHERE Restaurant_Name like '%Cafe%';
 
 
 -- Q.61  Find restaurants where the cuisine contains "Indian".
SELECT * FROM dataset WHERE Cuisine LIKE '%Indian%';


-- Q62 Display the first 5 characters of every restaurant name.
SELECT Restaurant_Name,LEFT(Restaurant_Name,5) AS first_five_letters FROM dataset;


-- Q63 Display the last 5 characters of every restaurant name.
SELECT Restaurant_Name,RIGHT(Restaurant_Name,5)AS last_characters FROM dataset;


-- Q64 Remove leading and trailing spaces from restaurant names.
SELECT Restaurant_Name, TRIM(Restaurant_Name) AS Cleaned_rest_name FROM dataset;


-- Conditional Aggregation
-- Q.65 Count restaurants that offer and do not offer online ordering.
 SELECT  SUM(case WHEN Online_Order = "Yes" THEN 1 ELSE 0 END) AS online_available,
 SUM(case WHEN Online_Order="No" THEN 1 ELSE 0 END) AS no_online  FROM dataset;
 
 
 -- Q.66 Count restaurants that allow and do not allow table booking.
 SELECT SUM(case WHEN Table_Booking = 'YES' THEN 1 ELSE 0 END)AS Table_booking_available,
 SUM(case WHEN Table_Booking = 'NO' THEN 1 ELSE 0 END )AS Not_Table_Booking_Available FROM dataset;
 
 
 -- Q.67 Find the percentage of restaurants that offer online ordering.
 SELECT SUM(case WHEN Online_Order ='Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*) AS online_percentage FROM dataset ;
 
 
 -- Q.68 Find the percentage of restaurants that allow table booking.
SELECT SUM(case WHEN Table_Booking = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*) AS Table_booking_percetage FROM dataset;


-- Q.69 For each city, show total restaurants,
-- restaurants offering online orders,
-- and restaurants allowing table booking.
WITH city_info AS(SELECT City,Online_Order,Table_Booking FROM dataset ),
count_city AS (SELECT City,Online_Order,Table_Booking, COUNT(*) OVER(PARTITION BY city) AS city_count FROM city_info)
SELECT city,city_count AS total_restaurants,SUM(case WHEN Online_Order='Yes' THEN 1 ELSE 0 END) OVER(PARTITION BY city) AS Total_online_order,
SUM(case WHEN Table_Booking='Yes' THEN 1 ELSE 0 END)OVER(PARTITION BY city)AS Total_table_booking FROM count_city;


-- another querry 
SELECT city,COUNT(*) AS Total_rest,SUM(case WHEN Online_Order='yes' THEN 1 ELSE 0 END)AS Total_online,
SUM(case WHEN Table_Booking ='yes' THEN 1 ELSE 0 END) AS total_booking FROM dataset GROUP BY city;



-- Q.70 For each city, calculate: Total restaurants, Average rating, Restaurants with rating > 4,Restaurants with rating < 3
-- Restaurants offering online orders
-- Restaurants allowing table booking
SELECT city,COUNT(*) AS total_rest,SUM(case WHEN Online_Order='yes' THEN 1 ELSE 0 END)AS Total_online,
SUM(case WHEN Table_Booking ='yes' THEN 1 ELSE 0 END) AS total_booking,
SUM(case WHEN Rating > 4 THEN 1 ELSE 0 END)AS rating_above_4,
SUM(case WHEN Rating <3 THEN 1 ELSE 0 END) AS rating_below_3,
AVG(Rating)AS avg_rating FROM dataset  GROUP BY city;


-- Now SOLVING USING CTE+WINDOW FUNCTIONS
WITH city_count AS(SELECT city,Online_Order,Table_Booking,Rating FROM dataset),
city_perform AS (SELECT city,COUNT(*)OVER (PARTITION BY city) AS total_rest ,AVG(Rating)OVER(PARTITION BY city)AS avg_rating,
SUM(case WHEN Rating >4 THEN 1 ELSE 0 END)OVER(PARTITION BY city) AS rating_above_4,
SUM(case WHEN Rating <3 THEN 1 ELSE 0 END)OVER(PARTITION BY city) AS rating_below_3 FROM city_count)
SELECT city,total_rest,rating_above_4,rating_below_3,avg_rating FROM city_perform;


-- SUBQUERIES
-- Q.71 Find restaurants whose rating is greater than the overall average rating.
SELECT Restaurant_Name,Rating FROM dataset WHERE Rating >(SELECT AVG(Rating) FROM dataset);



-- Q.72 Find restaurants whose cost is greater than the average cost.
SELECT Restaurant_Name,Approx_Cost_for_Two FROM dataset 
WHERE Approx_Cost_for_Two > (SELECT AVG(Approx_Cost_for_Two) FROM dataset);


-- Q.73 Find the restaurant(s) having the highest rating.
SELECT Restaurant_Name,Rating FROM dataset WHERE Rating =(SELECT MAX(Rating) FROM dataset);


-- Q.74 Find the restaurant(s) having the highest approximate cost for two.
SELECT Restaurant_Name,Approx_Cost_for_Two FROM dataset 
WHERE Approx_Cost_for_Two =(SELECT MAX(Approx_Cost_for_Two) FROM dataset);


-- Q.75 Find restaurants whose votes are greater than the average number of votes.
SELECT Restaurant_Name,Votes FROM dataset WHERE Votes >(SELECT AVG(Votes) FROM dataset);


-- Q.76 Find cities whose average restaurant rating
-- is greater than the overall average rating.
SELECT city, AVG(Rating) AS avg_rating FROM dataset GROUP BY city HAVING AVG(Rating)>(SELECT AVG(Rating) FROM dataset);


-- Q.77 Find all restaurants belonging to the city
-- having the highest number of restaurants.
SELECT city,Restaurant_Name,Rating FROM dataset WHERE city =(SELECT city FROM dataset  GROUP BY city ORDER BY COUNT(*) DESC LIMIT 1);


-- Q.78 Find the restaurant(s) having the highest rating within each city.
SELECT Restaurant_Name, City,Rating FROM (SELECT Restaurant_Name, City,Rating,
 DENSE_RANK() OVER(PARTITION BY city ORDER BY Rating DESC) AS rnk FROM dataset)AS highest_rank WHERE rnk =1;
 
 
 -- Q.79 Find restaurants whose rating is greater than
-- their own city's average rating.
SELECT Restaurant_Name,City,Rating FROM (SELECT Restaurant_Name,City,Rating,AVG(Rating) OVER (PARTITION BY city )AS avg_rating FROM dataset)
 AS city_rating WHERE Rating > avg_rating;



-- Q.80 Find the restaurant with the highest rating in every city.
-- Display City, Restaurant_Name, Rating and Votes.
WITH highest_rating_city AS (SELECT Restaurant_Name,City,Rating,Votes FROM dataset ),
highest_rating AS (SELECT*,RANK()OVER (PARTITION BY city ORDER BY Rating DESC)AS rnk FROM highest_rating_city)
SELECT Restaurant_Name,City,Rating,Votes FROM highest_rating WHERE rnk =1;




-- Q.81 Find the top 3 restaurants by rating in every city.Display:City,Restaurant_Name,Rating,Votes,Rank
WITH TOP_3_REST AS (SELECT city,Restaurant_Name,Rating,Votes FROM dataset),
rest_3 AS (SELECT*,RANK()OVER(PARTITION BY city ORDER BY Rating DESC) AS ranked FROM TOP_3_REST)
SELECT city,Restaurant_Name,Rating,Votes,ranked FROM rest_3 WHERE ranked <=3 ORDER BY city,ranked;


 -- Q.82 Find the restaurant(s) having the second-highest rating
-- in the entire dataset.
WITH high_rating AS(SELECT Restaurant_Name,Rating FROM dataset),
high_ranked AS(SELECT *,DENSE_RANK() OVER( ORDER BY Rating DESC)AS ranked FROM high_rating)
SELECT Restaurant_Name,Rating,ranked from high_ranked WHERE ranked =2;


-- Q.83Find the restaurant(s) having the second-highest rating in every city.
WITH high_rating AS(SELECT Restaurant_Name,Rating FROM dataset),
high_ranked AS(SELECT *,DENSE_RANK() OVER( PARTITION BY city ORDER BY Rating DESC)AS ranked FROM high_rating)
SELECT Restaurant_Name,Rating,ranked from high_ranked WHERE ranked =2;


-- Q.83 Find the restaurant(s) having the second-highest rating
-- in every city.
WITH highest_rest AS (SELECT Restaurant_Name,Rating,city FROM dataset),
Ranked AS (SELECT*,DENSE_RANK()OVER(PARTITION BY city ORDER BY Rating DESC)AS high_Rank FROM highest_rest)
SELECT Restaurant_Name,Rating,city,high_Rank FROM Ranked WHERE high_Rank=2;


-- Q.84 Calculate the average rating for each city
-- and rank cities from highest to lowest average rating.
WITH highest_average AS (SELECT AVG(Rating)AS avg_rating,city FROM dataset GROUP BY city),
ranked AS(SELECT*,RANK()OVER(PARTITION BY city ORDER BY avg_rating DESC)AS high_rank FROM highest_average)
SELECT city,avg_rating,high_rank FROM ranked;


-- Q.85 For every city, calculate:Total restaurants,Average rating,Average delivery time,Total votes
-- Rank cities based on average rating.
WITH city_performance AS( SELECT city,AVG(Rating) AS avg_rating,AVG(Delivery_Time_Min) AS avg_time ,
SUM(Votes) AS total_votes ,COUNT(*) AS total_rest FROM dataset GROUP BY city),
ranking AS(SELECT*,RANK()OVER( ORDER BY avg_rating DESC) AS ranked FROM city_performance)
SELECT city, avg_rating,avg_time,total_votes,total_rest ,ranked FROM ranking;



 -- Q.86 Rank all restaurants based on Votes from highest to lowest.Display:Restaurant_Name CityVotes
-- Vote_Rank
WITH high_votes AS (SELECT Restaurant_Name,city,Votes FROM dataset),
ranking AS(SELECT*,DENSE_RANK() OVER(ORDER BY Votes DESC) AS Ranks FROM high_votes)
SELECT Restaurant_Name,city,Votes,Ranks FROM ranking;



-- Q.87 Rank Restaurants by Rating Within Each Cuisine :For every cuisine, rank restaurants by rating.Display:Cuisine
-- Restaurant_Name,Rating,Cuisine_Rank
WITH Rest_Rating AS (SELECT Restaurant_Name,Rating,cuisine FROM dataset),
ranking AS (SELECT*,DENSE_RANK()OVER(PARTITION BY cuisine ORDER BY Rating DESC)AS ranked FROM Rest_Rating)
SELECT Restaurant_Name,Rating,cuisine,ranked FROM ranking ;


-- Q88.Find the top 3 highest-rated restaurants for every cuisine.Display:Cuisine,Restaurant Name,Rating,Votes,Rank
WITH high_rated AS (SELECT Restaurant_Name,Rating,cuisine FROM dataset),
ranking AS (SELECT*,DENSE_RANK()OVER(PARTITION BY cuisine ORDER BY Rating DESC)AS Ranked FROM high_rated)
SELECT Restaurant_Name,Rating,cuisine,Ranked FROM ranking WHERE Ranked<=3;


-- Q.89 Sort restaurants by Restaurant_ID and calculate a running total of Votes.Display:Restaurant_ID,Restaurant_Name,Votes
-- Running_Total_Votes
SELECT Restaurant_ID,Restaurant_Name,Votes,SUM(Votes) OVER(ORDER BY  Restaurant_ID) AS Running_total_votes FROM dataset;



-- Q.90 Running Average Rating Sort restaurants by Restaurant_ID and calculate the running average rating.
-- Display:Restaurant_ID,Restaurant_Name,Rating,Running_Average_Rating
SELECT Restaurant_ID,Restaurant_Name,Rating,AVG(Rating)OVER(ORDER BY Restaurant_ID)AS Running_average_Rating FROM dataset;



-- Q.91 For each restaurant, show the previous restaurant's rating based on Restaurant_ID.
-- Display:Restaurant_ID,Restaurant_Name,Rating,Previous_Rating
SELECT Restaurant_ID,Restaurant_Name,Rating,LAG(Rating)OVER(ORDER BY Restaurant_ID)AS Previous_Rating FROM dataset;


-- Q.92 For each restaurant, show the next restaurant's rating based on Restaurant_ID.
-- Display:Restaurant_ID,Restaurant_Name,Rating,Next_Rating
SELECT  Restaurant_ID,Restaurant_Name,Rating,LEAD(Rating)OVER(ORDER BY Restaurant_ID)AS NEXT_Rating FROM dataset;


-- Q.93 Rating Difference from Previous Restaurant 
-- Display:Restaurant_ID,Restaurant_Name,Rating,Previous_Rating,Rating_Difference
SELECT  Restaurant_ID,Restaurant_Name,Rating,LAG(Rating)OVER(ORDER BY Restaurant_ID)AS Previous_Rating ,
Rating-LAG(Rating)OVER(ORDER BY Restaurant_ID) AS Rating_diff 
FROM dataset;



-- Q.94 For every restaurant, display:Restaurant Name,City,Rating,City Average Rating
-- Difference from City Average
SELECT Restaurant_ID,Restaurant_Name,Rating,city,AVG(Rating)OVER(PARTITION BY city)AS city_average,
Rating-AVG(Rating)OVER(PARTITION BY city )AS diff_avg FROM dataset;



-- Q.95 For every restaurant, calculate its city average rating and classify it as:
-- Above Average,Average,Below Average
SELECT Restaurant_ID,Restaurant_Name,AVG(Rating)OVER(PARTITION BY CITY) AS average_rating,
case WHEN Rating>=AVG(Rating)OVER(PARTITION BY city) THEN 'Above_Average'
WHEN Rating= AVG(Rating)OVER(PARTITION BY city) THEN 'Average'
ELSE 'Below_Average'
END AS Rating_category FROM dataset;



-- Q.96 Find restaurants whose rating is higher than the overall average rating.
SELECT Restaurant_ID,Restaurant_Name,Rating FROM dataset WHERE Rating >(SELECT AVG(Rating) AS avg_rating from dataset);


-- Q.97 Find restaurants whose rating is equal to the highest rating in the dataset.
SELECT Restaurant_ID,Rating FROM dataset WHERE Rating = (SELECT MAX(Rating) FROM dataset);

-- Q.98 Find restaurants whose rating is equal to the lowest rating in the dataset.
SELECT Restaurant_ID,Restaurant_Name,Rating FROM dataset WHERE Rating =(SELECT MIN(Rating) FROM dataset);


-- Q.99 Find the restaurant(s) with the second-highest rating.
SELECT Restaurant_Name,Rating FROM dataset WHERE Rating = (SELECT MAX(Rating) FROM dataset WHERE Rating < (SELECT MAX(Rating) FROM dataset));


-- Q.100 Find the restaurant(s) with the second-highest rating.
SELECT
    Restaurant_ID,
    Restaurant_Name,
    Rating
FROM restaurant.dataset
WHERE Rating = (
    SELECT MAX(Rating)
    FROM restaurant.dataset
    WHERE Rating < (
        SELECT MAX(Rating)
        FROM restaurant.dataset
    )
);



-- Q101.Find the highest-rated restaurant in each city using a correlated subquery.
SELECT Restaurant_Name,city,Rating FROM dataset d WHERE Rating = (SELECT MAX(Rating) FROM dataset d1 WHERE d.city=d1.city);

-- Q.102 Create a CTE containing restaurant name, city and rating, then find restaurants with rating > 4.
WITH rest AS (SELECT Restaurant_Name,City,Rating FROM dataset)
SELECT Restaurant_Name ,Rating FROM rest WHERE Rating > 4 ;

-- Q.103 Create a CTE calculating the average rating for every city.
WITH CTE AS (SELECT Restaurant_Name,City,Rating FROM dataset )
SELECT city,AVG(Rating) AS avg_rating FROM CTE GROUP BY city;

-- Q.104 Using a CTE, find cities whose average rating is greater than 4.
WITH CTE AS (
    SELECT
        Restaurant_Name,
        Rating,
        City
    FROM restaurant.dataset
)
SELECT
    City,
    AVG(Rating) AS Avg_Rating
FROM CTE
GROUP BY City
HAVING AVG(Rating) > 4;


-- Q.105 Using a CTE, calculate the average rating and average delivery time for every city.
WITH CTE AS (SELECT Restaurant_Name,Rating,Delivery_Time_Min,city FROM dataset)
SELECT city , AVG(Rating) AS avg_rating,AVG(Delivery_Time_Min) AS avg_delivery_time FROM CTE GROUP BY city ORDER BY city;



-- Q.106 Using a CTE, classify restaurants into rating categories.
WITH CTE AS (SELECT Restaurant_Name,Rating,city FROM dataset)
SELECT Restaurant_Name, city,Rating, CASE
WHEN Rating >=4 THEN 'GOOD'
WHEN Rating>=2.5 THEN 'Average'
ELSE 'Bad'
END AS Rating_category FROM CTE ;



-- Q.107 Using a CTE, find the top 3 restaurants by rating in every city.
WITH CTE AS (SELECT Restaurant_Name,city,Rating,DENSE_RANK()OVER(ORDER BY Rating DESC )AS Ranked FROM dataset)
SELECT Restaurant_Name,city,Ranked,Rating FROM CTE WHERE Ranked<=3;



-- Q.108 Rank cities based on their average rating using a CTE.
WITH CTE AS (SELECT city,AVG(Rating) AS avg_rating FROM dataset GROUP BY city)
SELECT city ,avg_rating,RANK()OVER(ORDER BY avg_rating  DESC) AS Ranked FROM CTE;


-- Q.109 Find the best-performing city using a CTE.
WITH CTE AS (SELECT city,AVG(Rating) AS avg_rating FROM dataset GROUP BY city),
Ranked AS (SELECT city,RANK()OVER(ORDER BY avg_rating DESC) AS top_rated FROM CTE )
SELECT city,top_rated FROM Ranked WHERE top_rated = 1;



-- Q.110 Find the highest-rated restaurant in each city using RANK().
WITH CTE AS (SELECT Restaurant_Name,City,Rating FROM dataset ),
ranked AS (SELECT*,DENSE_RANK()OVER(PARTITION BY city ORDER BY Rating DESC) AS Ranked FROM CTE )
SELECT Restaurant_Name,City,Rating,Ranked FROM ranked WHERE Ranked = 1 ORDER BY city;


-- Q.111 Rank all restaurants by rating using ROW_NUMBER().
WITH CTE AS (SELECT Restaurant_Name,City,Rating,Location FROM dataset ),
ranked AS (SELECT *,ROW_NUMBER() OVER(ORDER BY Rating DESC ) AS Ranked_num FROM CTE)
SELECT Restaurant_Name,City,Rating,Location,Ranked_num FROM ranked ;


-- Q.112 Rank restaurants by rating within each city using ROW_NUMBER().
WITH CTE AS (SELECT Restaurant_Name,City,Rating,Location FROM dataset),
Ranked AS (SELECT*,ROW_NUMBER()OVER(PARTITION BY city ORDER BY Rating DESC) AS Ranked_rest FROM CTE )
SELECT Restaurant_Name,City,Rating,Ranked_rest FROM Ranked;


-- Q.113 Find the top 3 restaurants by rating in every city using ROW_NUMBER().
WITH CTE AS (SELECT Restaurant_Name,City,Rating FROM dataset),
ranked AS (SELECT*,ROW_NUMBER()OVER(PARTITION BY City ORDER BY Rating DESC)AS Top_Rated FROM CTE)
SELECT  Restaurant_Name,City,Rating,Top_Rated FROM ranked WHERE Top_Rated <=3;


-- Q.114 Calculate the running total of votes.
WITH CTE AS (SELECT Restaurant_ID,Votes FROM dataset)
SELECT Votes,SUM(Votes) OVER(ORDER BY Restaurant_ID DESC) AS running_average FROM CTE;

-- Q127. Calculate the cumulative maximum rating.

SELECT
    Restaurant_ID,
    Restaurant_Name,
    Rating,
    MAX(Rating) OVER (
        ORDER BY Restaurant_ID
    ) AS Cumulative_Max_Rating
FROM restaurant.dataset
ORDER BY Restaurant_ID;


-- Q 128 Calculate each restaurant's percentage contribution to total votes.
SELECT Restaurant_Name,City,Votes,ROUND(Votes*100/SUM(Votes)over(),2) AS Vote_Percentage_contribution FROM dataset;


-- Running total       → SUM() OVER (ORDER BY ...)
-- Running average     → AVG() OVER (ORDER BY ...)
-- Cumulative maximum  → MAX() OVER (ORDER BY ...)
-- Cumulative minimum  → MIN() OVER (ORDER BY ...)
-- Overall percentage  → value / SUM(value) OVER ()


-- Q 129 Find duplicate restaurant records
SELECT Restaurant_Name,Cuisine,City,Rating,COUNT(*) AS Duplicate_count FROM dataset GROUP BY Restaurant_Name,Cuisine,City,Rating HAVING COUNT(*)>1;


-- Q.130 Find duplicate restaurant names
SELECT Restaurant_Name ,COUNT(*) AS duplicate_count FROM dataset GROUP BY Restaurant_Name HAVING COUNT(*)>1;

-- Q.131 Find restaurants with missing/null values.
SELECT *
FROM dataset
WHERE Restaurant_ID IS NULL
   OR Restaurant_Name IS NULL
   OR Location IS NULL
   OR City IS NULL
   OR Restaurant_Type IS NULL
   OR Cuisine IS NULL
   OR Online_Order IS NULL
   OR Table_Booking IS NULL
   OR Rating IS NULL
   OR Votes IS NULL
   OR Approx_Cost_for_Two IS NULL
   OR Service_Type IS NULL
   OR Delivery_Time_Min IS NULL
   OR Reviews IS NULL;


-- Q.132 Replace NULL ratings using COALESCE().
SELECT Restaurant_Name,City,Rating,COALESCE(Rating,0) AS Rating FROM dataset;


-- Q.133 Use NULLIF() to prevent division-by-zero errors.
SELECT Restaurant_Name,Reviews,ROUND(Reviews/NULLIF(Votes,0),2) AS Review_per_vote FROM dataset;


-- Q.134 Calculate each city's percentage contribution to total votes.
WITH CTE AS(SELECT city,SUM(Votes) AS total_votes FROM dataset GROUP BY city )
SELECT city,total_votes,ROUND(total_votes*100/SUM(total_votes)OVER(),2)AS percentage_total FROM CTE;


-- Q.135  Calculate rating percentage distribution.
WITH CTE AS (SELECT Rating ,COUNT(*) AS total_rest FROM dataset GROUP BY Rating)
SELECT Rating, ROUND(total_rest*100/SUM(total_rest)over(),2) AS percentage FROM CTE;


-- Q.136 Calculate the percentage of restaurants offering online ordering.
WITH CTE AS (SELECT COUNT(*)AS total_rest,SUM(case WHEN Online_Order ="yes" THEN 1 ELSE 0 END)
AS Online_yes FROM dataset)
SELECT ROUND(Online_yes*100/total_rest ,2)AS Online_percentage FROM CTE ;


-- Q.137 Create a restaurant performance score using
-- Rating, Votes, Reviews and Delivery Time.
WITH Score_Data AS (
    SELECT
        Restaurant_ID,
        Restaurant_Name,
        City,
        Rating,
        Votes,
        Reviews,
        Delivery_Time_Min,

        (Rating / 5.0) AS Rating_Score,

        (Votes / NULLIF(MAX(Votes) OVER (), 0)) AS Vote_Score,

        (Reviews / NULLIF(MAX(Reviews) OVER (), 0)) AS Review_Score,

        (1 - (
            Delivery_Time_Min /
            NULLIF(MAX(Delivery_Time_Min) OVER (), 0)
        )) AS Delivery_Score

    FROM restaurant.dataset
)
SELECT
    Restaurant_ID,
    Restaurant_Name,
    City,
    Rating,
    Votes,
    Reviews,
    Delivery_Time_Min,

    ROUND(
        (
            Rating_Score * 0.40 +
            Vote_Score * 0.20 +
            Review_Score * 0.20 +
            Delivery_Score * 0.20
        ) * 100,
        2
    ) AS Performance_Score

FROM Score_Data;



-- Q.138 For every restaurant, calculate its 3-restaurant moving average rating.
SELECT Restaurant_ID,Rating,AVG(Rating)OVER(ORDER BY Restaurant_ID ROWS BETWEEN  2  PRECEDING  AND CURRENT ROW) AS 
3_moving_average_rating FROM dataset;



-- From beginning → current row
-- ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW

-- Previous 2 → current row
-- ROWS BETWEEN 2 PRECEDING AND CURRENT ROW

-- Current → next 2
-- ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING

-- Previous 2 → next 2
-- ROWS BETWEEN 2 PRECEDING AND 2 FOLLOWING

-- Current → last row
-- ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING


-- Q.139 For every city, calculate the 3-restaurant moving average rating.
SELECT Restaurant_ID,City,Rating,AVG(Rating) 
OVER(PARTITION BY city ORDER BY Restaurant_ID ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_average_rating FROM dataset;


-- Q.140 Find restaurants whose rating is higher than their previous 3-restaurant average.
WITH CTE AS(SELECT Restaurant_ID,Restaurant_Name,City,Rating,AVG(Rating)
OVER(ORDER BY Restaurant_ID  ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING) AS previous_3_rest FROM dataset)
SELECT Restaurant_ID,Restaurant_Name,Rating,City,PREVIOUS_3_REST FROM CTE WHERE Rating > previous_3_rest;



-- Q.141 Calculate the difference between the current rating and the 3-row moving average.
SELECT Restaurant_Name,City,Rating,ROUND(AVG(Rating)OVER
(ORDER BY Restaurant_ID ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS 3_row_moving_average ,ROUND(Rating-AVG(Rating)OVER
(ORDER BY Restaurant_ID ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS difference FROM dataset;



-- Q.142 Calculate a 7-row moving average of delivery time.
SELECT
    Restaurant_ID,
    Restaurant_Name,
    City,
    Delivery_Time_Min,
    ROUND(
        AVG(Delivery_Time_Min) OVER (
            ORDER BY Restaurant_ID
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS Moving_Average_Delivery_Time
FROM restaurant.dataset
ORDER BY Restaurant_ID;



-- Q.143 Find the second-highest-rated restaurant in each city withOUT using LIMIT.
WITH CTE AS (SELECT Restaurant_Name,City,Rating FROM dataset),
ranked AS (SELECT*,DENSE_RANK()OVER(PARTITION BY city order by Rating DESC)AS Ranking FROM CTE )
SELECT Restaurant_Name,City,Rating,Ranking FROM ranked WHERE Ranking =2 ;


-- Q.144 Find cities with more restaurants than the average number of restaurants per city.
WITH CTE AS (
    SELECT City, COUNT(*) AS total_rest
    FROM dataset
    GROUP BY City
),
Avearge AS (
    SELECT AVG(total_rest) AS total_avg
    FROM CTE
)
SELECT
    City,
    total_rest,
    total_avg
FROM CTE
CROSS JOIN Avearge
WHERE total_rest > total_avg;



-- Q.145 Find cuisines with more restaurants than the average cuisine count.
WITH CTE AS (SELECT cuisine ,COUNT(*) AS total_rest FROM dataset GROUP BY cuisine),
average AS (SELECT AVG(total_rest) AS total_avg FROM CTE)
SELECT cuisine,total_rest,total_avg FROM CTE CROSS JOIN average WHERE total_rest > total_avg ;


-- Q.146 Find the city with the highest percentage of online-ordering restaurants.
WITH CTE AS (SELECT City,SUM(CASE WHEN Online_Order='Yes' THEN 1 ELSE 0 END) AS available_online,COUNT(*)
 AS total_rest FROM dataset GROUP BY city),
 Percentage AS (SELECT City,total_rest,available_online, ROUND(available_online*100/total_rest,2) AS Percentage_count FROM CTE),
 RANKED AS (SELECT*,RANK()OVER( ORDER BY Percentage_count DESC) AS Ranking FROM Percentage)
 SELECT city ,available_online,percentage_count,Ranking FROM RANKED WHERE Ranking = 1 HAVING COUNT(*)=100;
 
 
 
 -- Q.147 Find the cuisine with the highest average rating among cuisines having at least 100 restaurants.
 WITH CTE AS (
    SELECT
        Cuisine,
        AVG(Rating) AS Average_Rating,
        COUNT(*) AS Total_Rest
    FROM restaurant.dataset
    GROUP BY Cuisine
    HAVING COUNT(*) >= 100
),
Ranking AS (
    SELECT *,
        RANK() OVER (
            ORDER BY Average_Rating DESC
        ) AS Ranked
    FROM CTE
)
SELECT
    Cuisine,
    Average_Rating,
    Total_Rest,
    Ranked
FROM Ranking
WHERE Ranked = 1;


-- Q.148 Find cities where the top-rated restaurant's rating is more than 0.5 points above the city average.
WITH CTE AS(SELECT city,AVG(Rating) AS average_rating,Max(Rating) AS top_rated ,COUNT(*) AS total_rest FROM dataset GROUP BY city),
Ranking AS (SELECT*,RANK()OVER(PARTITION BY city ORDER BY top_rated DESC)AS ranked FROM CTE)
SELECT city,average_rating,total_rest,ranked,top_rated  FROM Ranking WHERE top_rated > average_rating +0.5AND ranked= 1;


--  Advanced CTEs & Subqueries
-- Q.149 Find restaurants whose rating is above their city's average rating and whose votes are above their city's average votes.
WITH CTE AS (SELECT Restaurant_Name,city,Votes,Rating FROM dataset),
Average  AS (SELECT Restaurant_Name,city,Votes,Rating,AVG(Rating)OVER(PARTITION BY city) AS Average_rating,
 AVG(Votes)OVER(PARTITION BY city) AS Average_votes FROM CTE)
SELECT Restaurant_Name,Rating,Votes,city,Average_rating,Average_votes FROM Average WHERE Rating >Average_rating AND Votes > Average_votes;



-- Q.150  Find restaurants whose rating is above the overall average rating but whose delivery time is below the overall average delivery time.
WITH CTE AS(SELECT Restaurant_Name,Rating,Delivery_Time_Min FROM dataset),
avg_Rating_time AS (SELECT Restaurant_Name,Rating,Delivery_Time_Min ,
AVG(Rating)OVER() AS avg_rating,AVG(Delivery_Time_Min) OVER()AS avg_time  FROM CTE)
SELECT  Restaurant_Name,Rating,Delivery_Time_Min,avg_rating,avg_time FROM avg_Rating_time  
WHERE Rating > avg_rating AND Delivery_Time_Min < avg_time;



-- Q.151 Find cities whose average rating is higher than the overall average rating.
WITH CTE AS (SELECT Restaurant_Name,City,Rating FROM dataset),
average AS (SELECT Restaurant_Name,City,Rating ,AVG(Rating)OVER(PARTITION BY city ) AS avg_rating FROM CTE)
SELECT Restaurant_Name,City,Rating,avg_rating FROM average WHERE avg_rating >Rating;



-- Q.152 Find the city with the highest average rating.
WITH CTE AS (SELECT City,AVG(Rating) AS avg_rating FROM dataset GROUP BY city),
ranking AS (SELECT*,RANK() OVER(order by avg_rating DESC) AS Ranked FROM CTE)
SELECT city,avg_rating,Ranked FROM ranking WHERE Ranked =1;


-- Q.153 Find the restaurant with the highest number of votes in each city using a correlated subquery
SELECT City ,votes FROM dataset d WHERE Votes = (SELECT MAX(Votes) AS Max_votes FROM dataset d1 WHERE d.city=d1.city) ;


-- Q.154 Calculate a 3-row moving average of rating within each city.
WITH CTE AS (SELECT Restaurant_ID,Restaurant_Name,City,Rating FROM dataset),
Average AS (SELECT Restaurant_ID,Restaurant_Name,City,Rating,AVG(Rating)OVER(PARTITION BY City ORDER BY Restaurant_ID ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
 AS average_3_row_rating FROM CTE)
 SELECT Restaurant_ID,Restaurant_Name,City,Rating,average_3_row_rating FROM Average;
 
 
 
 -- Q.155 Calculate the moving average of votes for the current restaurant and next 2 restaurants.
 WITH CTE AS (SELECT Restaurant_ID,Restaurant_Name,Votes FROM dataset),
 Average AS (SELECT Restaurant_ID,Restaurant_Name,Votes,AVG(Votes)OVER(ORDER BY Restaurant_ID ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING) 
 AS avg_votes FROM CTE)
 SELECT  Restaurant_ID,Restaurant_Name,Votes,avg_votes  FROM Average;
 
 
 -- Q.156 Calculate the average rating across the next 3 restaurants, excluding the current restaurant.
 WITH CTE AS (SELECT Restaurant_ID,Restaurant_Name,Rating FROM dataset),
 Average AS (SELECT Restaurant_ID,Restaurant_Name,Rating,AVG(Rating)OVER(ORDER BY Restaurant_ID ROWS BETWEEN 1 FOLLOWING AND 3 FOLLOWING )AS avg_rating FROM CTE)
 SELECT Restaurant_ID,Restaurant_Name,Rating,avg_rating FROM Average;
 
 
 -- Q.157 Calculate the difference between the current rating and its previous 3-restaurant average.
 WITH CTE AS (SELECT Restaurant_ID,Restaurant_Name,Rating FROM dataset ),
 difference AS (SELECT Restaurant_ID,Restaurant_Name,Rating,AVG(Rating)OVER(ORDER BY Restaurant_ID 
ROWS BETWEEN 3 PRECEDING AND 1  PRECEDING) AS past_3_rating FROM CTE)
 SELECT Restaurant_ID,Restaurant_Name,Rating-past_3_rating FROM difference;
 
 
 -- Q.158 Find the highest-rated restaurant's rating in each city using FIRST_VALUE().
 SELECT
    Restaurant_ID,
    Restaurant_Name,
    City,
    Rating,
    FIRST_VALUE(Rating) OVER (
        PARTITION BY City
        ORDER BY Rating DESC
    ) AS Highest_Rating_In_City
FROM dataset
ORDER BY City, Rating DESC;

-- Q.159 Show every restaurant's rating alongside the highest rating in its city.
SELECT Restaurant_ID,Restaurant_Name,City,Rating,FIRST_VALUE(Rating)
OVER(PARTITION BY City ORDER BY Rating DESC)AS highest_rating FROM dataset;


-- Q.160 Find the previous restaurant's rating within each city using LAG().
SELECT Restaurant_ID,Restaurant_Name,City,Rating,LAG(Rating)
OVER(PARTITION BY City ORDER BY Restaurant_ID)AS previous_rating FROM dataset;

-- Q.161 Calculate the difference between each restaurant's rating and the highest rating in its city.
SELECT Restaurant_ID,Restaurant_Name,City,Rating,Rating - First_value(Rating) 
OVER(PARTITION BY city ORDER BY Rating DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS rating_diff FROM dataset;


-- Q.162 Divide restaurants into 4 rating groups using NTILE(4)
SELECT Restaurant_ID,Restaurant_Name,City,Rating,NTILE(4) OVER (ORDER BY Rating DESC) AS Rating_group FROM dataset;


-- Q.163 Divide restaurants into 10 groups based on votes using NTILE(10)
SELECT Restaurant_ID,Restaurant_Name,Votes,NTILE(10)OVER(ORDER BY Votes DESC )AS 10_groups FROM dataset;


-- Q.164 Find restaurants belonging to the top 10% based on votes.
WITH CTE AS(SELECT Restaurant_ID,Restaurant_Name,Votes ,NTILE(10)OVER(ORDER BY Votes DESC) AS voting_group FROM dataset)
SELECT Restaurant_ID,Restaurant_Name,Votes,voting_group FROM CTE WHERE voting_group = 1;


-- Q.165 Find restaurants belonging to the bottom 10% based on rating.
WITH CTE AS (SELECT Restaurant_ID,Restaurant_Name,Votes ,NTILE(10)OVER(ORDER BY Rating DESC) AS Rating_group FROM dataset)
SELECT Restaurant_ID,Restaurant_Name,Votes,Rating_group FROM CTE WHERE Rating_group =10;


-- Q.166 Find the top 3 restaurants in each city using rating, while handling ties correctly.
WITH CTE AS (SELECT 


-- Q.166 Divide restaurants into 5 performance groups based on rating and votes.
WITH CTE AS (SELECT Restaurant_ID,Restaurant_Name,Rating,Votes,(Rating/5)*0.5 + (votes/nullif(max(Votes) over(),0))*0.5 AS 
performance FROM dataset),
Divide  AS (SELECT*,NTILE(5) OVER(ORDER BY performance DESC) AS 5_groups FROM CTE)
SELECT Restaurant_ID,Restaurant_Name,Rating,Votes,performance*100,5_groups FROM Divide ;


-- Q.167 Find the top 20% restaurants in each city based on votes
WITH CTE AS (
    SELECT
        Restaurant_ID,
        Restaurant_Name,
        City,
        Votes,
        NTILE(5) OVER (
            PARTITION BY City
            ORDER BY Votes DESC
        ) AS Vote_Group
    FROM dataset
)
SELECT
    Restaurant_ID,
    Restaurant_Name,
    City,
    Votes,
    Vote_Group
FROM CTE
WHERE Vote_Group = 1
ORDER BY City, Votes DESC;


-- Q.168 Find the best restaurant in every city based on a combination of rating and votes.
WITH CTE AS (SELECT Restaurant_ID,Restaurant_Name,City,Rating,Votes,
(Rating/5)*0.5 + (Votes/NULLIF(MAX(Votes) over(),0))*0.5 AS performance FROM dataset),
best AS (SELECT*,Rank()OVER(PARTITION BY city ORDER BY performance DESC) AS Ranked FROM CTE)
SELECT Restaurant_ID,Restaurant_Name,City,Rating,Votes,performance*100,Ranked FROM best WHERE Ranked = 1;


 -- Q.169 Find the top 3 restaurants in each city using rating, while handling ties correctly.
 WITH CTE AS (SELECT Restaurant_Name,City,Rating FROM dataset),
 ranking AS (SELECT Restaurant_Name,City,Rating,RANK()OVER(PARTITION BY city ORDER BY Rating DESC)AS Ranked FROM CTE)
 SELECT Restaurant_Name,City,Rating,Ranked FROM ranking WHERE Ranked <=3;
 
 
 -- Q.170 Find restaurants that are in the top 10% of votes but have below-average ratings.
 WITH CTE AS (SELECT Restaurant_Name,City,Votes,Rating FROM dataset),
 grp AS (SELECT *,NTILE(10)OVER(ORDER BY Votes DESC)AS Vote_group,
 AVG(Rating)over() AS avg_rating FROM CTE)
 SELECT Restaurant_Name,City,Votes,Rating,Vote_group,avg_rating FROM grp WHERE Vote_group = 1 AND Rating<avg_rating;
 
 
 -- JOINs + DATE/TIME + BUSINESS ANALYSIS
 -- Q.171 Display each order along with Order_ID, Order_Date,Order_Amount, Restaurant_Name and City.
 SELECT o.order_id,o.order_date,o.order_amount ,d.Restaurant_Name,d.city FROM orders o join dataset d ON o.Restaurant_id =d.Restaurant_id;

-- Q.172 Display each order along with Order_ID,
-- Customer_Name, Order_Amount and Order_Status.
SELECT c.customer_Name,o.order_id,o.order_Amount,o.order_Status FROM orders o join customers c ON o.customer_id=c.customer_id;


-- Q.173 Find the total number of orders for each restaurant.
 SELECT d.Restaurant_ID,d.Restaurant_Name,COUNT(o.order_id) AS Total_orders FROM orders o
 JOIN dataset d  ON o.Restaurant_ID = d.Restaurant_ID GROUP BY d.Restaurant_ID,d.Restaurant_Name ORDER BY Total_orders DESC;
 
 
 -- Q.174 Find the total revenue generated by each restaurant.
SELECT d.Restaurant_Name,SUM(o.Order_Amount) AS total_revenue FROM dataset d 
JOIN orders O ON d.Restaurant_ID =o.Restaurant_ID GROUP BY d.Restaurant_Name ORDER BY total_revenue DESC;


-- Q.175 Find the average order amount for each city.
SELECT d.city ,AVG(o.Order_Amount) AS average_order_amount FROM dataset d JOIN orders O on
 d.Restaurant_ID =o.Restaurant_ID GROUP BY d.city ORDER BY average_order_amount  DESC;
 
 
 -- Q176.Display all orders placed in January 2025.
 SELECT * FROM orders WHERE order_date >= '2025-01-01' AND order_date <='2025-02-01';
 
 -- Q.177 Find the number of orders for each month.
 SELECT MONTH(Order_Date) AS MONTH_NUMBER ,MONTHNAME(Order_Date)AS MONTH_NAME, 
 COUNT(*)AS Total_orders FROM orders GROUP BY MONTH_NUMBER,MONTH_NAME ORDER BY Total_orders DESC;
 
 
-- Q.178 Find the total revenue for each month.
SELECT MONTH(Order_Date) AS Month_number ,MONTHNAME(Order_Date) AS month_name ,SUM(Order_Amount) AS total_revenue FROM orders 
GROUP BY Month_number,month_name ORDER BY total_revenue DESC;


-- Q.179 Find the number of orders for each day of the week.
SELECT DAYOFWEEK(Order_Date) AS Day_number ,DAYNAME(Order_Date) AS Day_name, COUNT(*) AS Total_orders_per_day FROM orders 
GROUP BY Day_number,Day_name ORDER BY Total_orders_per_day;   

-- Q.180  Find the day of the week with the highest number of orders.
SELECT DAYOFWEEK(Order_Date) AS day_number,DAYNAME(Order_Date) AS day_name,COUNT(*) AS Total_orders_per_day FROM orders 
GROUP BY Day_number,Day_name ORDER BY Total_orders_per_day LIMIT 1; 


-- Q.181 Find the monthly cancellation rate.
  SELECT MONTH(Order_Date) AS month_number ,MONTHNAME(Order_Date) AS month_name ,COUNT(*) AS total_orders,
  SUM(CASE  WHEN Order_Status = 'Cancelled' THEN 1 ELSE 0 END)AS cancellation_orders,
  ROUND(SUM(CASE  WHEN Order_Status = 'Cancelled' THEN 1 ELSE 0 END)*100/COUNT(*),2) AS Cancellation_rate FROM orders 
  GROUP BY month_number, month_name ORDER BY Cancellation_rate DESC;
  
  
  -- ADVANCED JOIN + BUSINESS QUESTIONS
  -- Q.182 Find the top 10 restaurants by total revenue.
  SELECT d.Restaurant_Name,SUM(O.Order_Amount) AS total_revenue FROM dataset d JOIN orders o ON d.Restaurant_ID=o.Restaurant_ID 
  GROUP BY d.Restaurant_Name ORDER BY total_revenue DESC LIMIT 10;
  
  -- Q.183 Find restaurants that have more than 100 orders
-- and average review rating above 4.
SELECT d.Restaurant_Name,COUNT(DISTINCT o.order_id ) AS total_orders ,AVG(r.Review_Rating) AS avg_rating FROM dataset d 
join orders o on d.Restaurant_ID = o.Restaurant_ID join reviews r on d.Restaurant_ID=r.Restaurant_ID 
GROUP BY d.Restaurant_ID,d.Restaurant_Name HAVING(COUNT(DISTINCT o.order_id)>100) AND AVG(r.Review_Rating)>4 ORDER BY total_orders DESC;











 
 








 





