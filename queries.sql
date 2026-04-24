-- faturamento total
select sum(faturamento) as faturamento_total
from vendas;

-- volume total vendido
select sum(qtd_vendida) as total_vendido
from vendas;

-- faturamento por cidade
select cidade, sum(faturamento) as total
from vendas
group by cidade
order by total desc;

-- evolução mensal
select 
    date_trunc('month', data_venda) as mes,
    sum(faturamento) as total
from vendas
group by mes
order by mes;

-- ticket medio
select 
    sum(faturamento) / sum(qtd_vendida) as ticket_medio
from vendas;

-- ranking de cidades
with ranking as (
    select cidade, sum(faturamento) as total
    from vendas
    group by cidade
)
select *
from ranking
order by total desc;