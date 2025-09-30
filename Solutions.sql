select * from Sallah 
SELECT MONTH([month]) AS MonthNumber
FROM sallah  



--1. Retrieve all records related to the agent named "Rania"-
select * from sallah
where Agent_Name='rania'




--2. Display the number of calls offered for each day
select sum(calls_offered) number_Calls_offered,Day(date) as Day,date
from sallah
group by Day(date), date



-- 3. List all unique agent names. 
select distinct(Agent_name )
from sallah


--4.Calculate the average ASA (Average Speed of Answer)
SELECT round(AVG(ASA),2) AS Average_ASA
FROM sallah;



--5.Sort the data by the number of abandoned calls in descending order. 
select * from sallah
order by calls_abandon desc




--6.Calculate the total forecasted calls and total offered calls for the month of February.
SELECT 
    sum(Forecasted_Calls) AS Total_Forecasted_Calls,
    sum(Calls_Offered) AS Total_Calls_Offered
FROM sallah
WHERE MONTH(Date) = 2



--7. For each agent, calculate the call handling rate as a percentage of handled calls to offered calls.
select  round(cast(sum(calls_handled) as decimal ) /cast (sum(calls_offered) as decimal),3) as handling_rate
,Agent_name
from sallah 
group by agent_name



--8. Using a CASE statement,
--classify each day's ASA as: - "Excellent" if ASA < 5 -
--"Good" if ASA is between 5 and 10 - 
--"Poor" if ASA > 10 

SELECT 
    ASA,
    CASE 
        WHEN ASA < 5 THEN 'Excellent'
        WHEN ASA BETWEEN 5 AND 10 THEN 'Good'
        WHEN ASA > 10 THEN 'Poor'
    END AS Classifying
FROM sallah;




--9. Show the records where the number of abandoned calls is above the average number of abandoned calls.
SELECT *
FROM sallah
WHERE calls_abandon > (
    SELECT AVG(calls_abandon) FROM sallah
);
--CHAT GPT 



--10. Create a SQL View that shows, for each agent, the total number of handled and abandoned calls.
 
 CREATE VIEW Agent_Call_Summary AS
SELECT 
    Agent_Name,
    SUM(calls_handled) AS Total_Calls_Handled,
    SUM(calls_abandon) AS Total_Calls_Abandoned
FROM sallah
GROUP BY Agent_Name;

SELECT * FROM Agent_Call_Summary;
