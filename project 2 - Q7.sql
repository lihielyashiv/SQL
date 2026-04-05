with monthlySales
as
(
select year(OrderDate) as OrderYear, month(OrderDate) as OrderMonth, 
		sum(ExtendedPrice-TaxAmount) as MonthlyTotal
from Sales.Invoices I left join Sales.InvoiceLines IL on I.InvoiceID=IL.InvoiceID
		left join Sales.Orders O on I.OrderID=O.OrderID
group by year(OrderDate), month(OrderDate)
)
,cte_1
as
(
select OrderYear, OrderMonth, MonthlyTotal,
	sum(MonthlyTotal) over (partition by OrderYear order by OrderMonth) as MonthlyTotalCumolative
from monthlySales
)
, cte_yearlySales
as
(
select OrderYear, sum(MonthlyTotal) as YearlyTotal 
from monthlySales
group by OrderYear
)
select OrderYear, OrderMonth, cast(OrderMonth as varchar(10)) as monthName, monthlyTotal,
		MonthlyTotalCumolative from cte_1
UNION ALL
select OrderYear, 13, 'Grand Total',YearlyTotal, YearlyTotal from cte_yearlySales
order by 1,2


