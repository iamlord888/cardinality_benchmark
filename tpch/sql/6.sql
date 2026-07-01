-- using default substitutions


select
	sum(l_extendedprice * l_discount) as revenue
from
	lineitem
where
	l_shipdate >= to_date('1994-01-01','YYYY-MM-DD')
	and l_shipdate < to_date('1994-01-01','YYYY-MM-DD') + interval '1' year
	and l_discount between .06 - 0.01 and .06 + 0.01
	and l_quantity < 24;
--#SET ROWS_FETCH -1;
