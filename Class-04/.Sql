-- Com SQL que vimos até agora conseguimos dois tipos de resultado: todas as linhas 
-- (com ou sem filtro/where) ou linhas agrupadas (group by)

-- Calcular: Quantos produtos únicos existem? Quantos produtos no total? Qual é o valor total pago?

SELECT order_id,
       COUNT(order_id) AS unique_product,
       SUM(quantity) AS total_quantity,
       SUM(unit_price * quantity) AS total_price
FROM order_details
GROUP BY order_id
ORDER BY order_id;

-- Window Functions Syntax componentes

window_function_name(arg1, arg2, ...) OVER (
  [PARTITION BY partition_expression, ...]
  [ORDER BY sort_expression [ASC | DESC], ...]
)

-- window_function_name: Este é o nome da função de janela que você deseja usar, como SUM, RANK, LEAD, etc.

-- arg1, arg2, ...: Estes são os argumentos que você passa para a função de janela, se ela exigir algum.
--  Por exemplo, para a função SUM, você especificaria a coluna que deseja somar.

-- VER: Principal conceito das windows functions, ele que cria essa "Janela" onde fazem nossos cálculos

-- PARTITION BY: Esta cláusula opcional divide o conjunto de resultados em partições ou grupos. 
-- A função de janela opera independentemente dentro de cada partição.

-- ORDER BY: Esta cláusula opcional especifica a ordem em que as linhas são processadas dentro 
-- de cada partição. Você pode especificar a ordem ascendente (ASC) ou descendente (DESC).

SELECT DISTINCT order_id,
   COUNT(order_id) OVER (PARTITION BY order_id) AS unique_product,
   SUM(quantity) OVER (PARTITION BY order_id) AS total_quantity,
   SUM(unit_price * quantity) OVER (PARTITION BY order_id) AS total_price
FROM order_details
ORDER BY order_id;

-- MIN (), MAX (), AVG ()
-- Quais são os valores mínimo, máximo e médio de frete pago por cada cliente? (tabela orders)

-- Usando Group by

SELECT customer_id,
   MIN(freight) AS min_freight,
   MAX(freight) AS max_freight,
   AVG(freight) AS avg_freight
FROM orders
GROUP BY customer_id
ORDER BY customer_id;

-- Detalhes da Consulta Ajustada:
-- customer_id: Seleciona o identificador único do cliente da tabela orders.
-- MIN(freight) AS min_freight: Calcula o valor mínimo de frete para cada cliente.
-- MAX(freight) AS max_freight: Calcula o valor máximo de frete para cada cliente.
-- AVG(freight) AS avg_freight: Calcula o valor médio de frete para cada cliente.

-- Detalhes da Consulta Ajustada:
-- customer_id: Seleciona o identificador único do cliente da tabela orders.
-- MIN(freight) AS min_freight: Calcula o valor mínimo de frete para cada cliente.
-- MAX(freight) AS max_freight: Calcula o valor máximo de frete para cada cliente.
-- AVG(freight) AS avg_freight: Calcula o valor médio de frete para cada cliente.

-- Usando Windows Function
SELECT DISTINCT customer_id,
   MIN(freight) OVER (PARTITION BY customer_id) AS min_freight,
   MAX(freight) OVER (PARTITION BY customer_id) AS max_freight,
   AVG(freight) OVER (PARTITION BY customer_id) AS avg_freight
FROM orders
ORDER BY customer_id;

-- Explicação da Consulta Ajustada:
-- customer_id: Seleciona o identificador único do cliente da tabela orders.
-- MIN(freight) OVER (PARTITION BY customer_id): Utiliza a função de janela MIN para calcular o valor mínimo de frete para cada grupo de registros que têm o mesmo customer_id.
-- MAX(freight) OVER (PARTITION BY customer_id): Utiliza a função de janela MAX para calcular o valor máximo de frete para cada customer_id.
-- AVG(freight) OVER (PARTITION BY customer_id): Utiliza a função de janela AVG para calcular o valor médio de frete para cada customer_id.

-- Características das Funções de Janela:
-- Funções de Janela (OVER): As funções de janela permitem que você execute cálculos sobre um conjunto 
-- de linhas relacionadas a cada entrada. Ao usar o PARTITION BY customer_id, a função de janela é 
-- reiniciada para cada novo customer_id. Isso significa que cada cálculo de MIN, MAX, e AVG é confinado
-- ao conjunto de ordens de cada cliente individualmente.
-- DISTINCT: A cláusula DISTINCT é utilizada para garantir que cada customer_id apareça apenas uma 
-- vez nos resultados finais, juntamente com seus respectivos valores de frete mínimo, máximo e médio.
-- Isso é necessário porque as funções de janela calculam valores para cada linha, e sem DISTINCT, 
--cada customer_id poderia aparecer múltiplas vezes se houver várias ordens por cliente.

-- Exemplo sem GROUP BY
-- Considere a seguinte consulta sem usar GROUP BY:

-- 830 linhas
SELECT customer_id, freight
FROM orders;

-- Essa consulta simplesmente seleciona o customer_id e o freight de cada ordem.
--  Se houver múltiplas ordens para cada cliente, cada ordem aparecerá como uma linha
--  separada no conjunto de resultados.

-- Exemplo com GROUP BY
-- Agora, vamos adicionar GROUP BY e funções de agregação:

-- 89 linhas
SELECT customer_id,
       MIN(freight) AS min_freight,
       MAX(freight) AS max_freight,
       AVG(freight) AS avg_freight
FROM orders
GROUP BY customer_id
ORDER BY customer_id;

-- Limitação do SELECT com GROUP BY:
-- Se você tentar selecionar uma coluna que não está incluída na cláusula GROUP BY e que 
-- não é uma expressão agregada, a consulta falhará. Por exemplo, a consulta a seguir resultará 
--em erro porque order_date não está em uma função agregada nem no GROUP BY:

SELECT customer_id, order_date, AVG(freight) AS avg_freight
FROM orders
GROUP BY customer_id;

-- Consulta com Funções de Janela
-- Aqui está como você pode escrever uma consulta que utiliza funções de janela para calcular 
-- o frete mínimo, máximo e médio para cada cliente sem colapsar as linhas:

SELECT 
    customer_id,
    order_id,  -- Mantendo a visibilidade de cada pedido
    freight,
    MIN(freight) OVER (PARTITION BY customer_id) AS min_freight,
    MAX(freight) OVER (PARTITION BY customer_id) AS max_freight,
    AVG(freight) OVER (PARTITION BY customer_id) AS avg_freight
FROM orders
ORDER BY customer_id, order_id;

-- 2.1 RANK(), DENSE_RANK() e ROW_NUMBER()
-- RANK(): Atribui um rank único a cada linha, deixando lacunas em caso de empates.
--DENSE_RANK(): Atribui um rank único a cada linha, com ranks contínuos para linhas empatadas.
-- ROW_NUMBER(): Atribui um número inteiro sequencial único a cada linha, independentemente de empates, 
-- sem lacunas.
-- Exemplo: Classificação dos produtos mais venvidos POR order ID
-- ex: o mesmo produto pode ficar em primeiro por ter vendido muito por ORDER e depois ficar em 
-- segundo por ter vendido muito por ORDER.

SELECT  
  o.order_id, 
  p.product_name, 
  (o.unit_price * o.quantity) AS total_sale,
  ROW_NUMBER() OVER (ORDER BY (o.unit_price * o.quantity) DESC) AS order_rn, 
  RANK() OVER (ORDER BY (o.unit_price * o.quantity) DESC) AS order_rank, 
  DENSE_RANK() OVER (ORDER BY (o.unit_price * o.quantity) DESC) AS order_dense
FROM  
  order_details o
JOIN 
  products p ON p.product_id = o.product_id;

-- Explicação da Consulta
-- Seleção de Dados: A consulta seleciona o order_id, product_name da tabela products,
-- e calcula total_sale como o produto de unit_price e quantity da tabela order_details.

-- Funções de Classificação:

-- ROW_NUMBER(): Atribui um número sequencial a cada linha baseada no total de vendas (total_sale),
-- ordenado do maior para o menor. Cada linha recebe um número único dentro do conjunto de resultados 
--inteiro.
-- RANK(): Atribui um rank a cada linha baseado no total_sale, onde linhas com valores iguais recebem 
-- o mesmo rank, e o próximo rank disponível considera os empates (por exemplo, se dois itens 
-- compartilham o primeiro lugar, o próximo item será o terceiro).
-- DENSE_RANK(): Funciona de forma similar ao RANK(), mas os ranks subsequentes não têm lacunas.
-- Se dois itens estão empatados no primeiro lugar, o próximo item será o segundo.
-- JOIN: A junção entre order_details e products é feita pelo product_id, permitindo que o nome
-- do produto seja incluído nos resultados baseados nos IDs correspondentes em ambas as tabelas.

-- Exemplo: Classificação dos produtos mais venvidos usnado SUB QUERY

SELECT  
  sales.product_name, 
  total_sale,
  ROW_NUMBER() OVER (ORDER BY total_sale DESC) AS order_rn, 
  RANK() OVER (ORDER BY total_sale DESC) AS order_rank, 
  DENSE_RANK() OVER (ORDER BY total_sale DESC) AS order_dense
FROM (
  SELECT 
    p.product_name, 
    SUM(o.unit_price * o.quantity) AS total_sale
  FROM  
    order_details o
  JOIN 
    products p ON p.product_id = o.product_id
  GROUP BY p.product_name
) AS sales
ORDER BY sales.product_name;

-- Funções PERCENT_RANK() e CUME_DIST()
-- Ambos retornam um valor entre 0 e 1

-- PERCENT_RANK(): Calcula o rank relativo de uma linha específica dentro do conjunto de resultados
-- como uma porcentagem. É computado usando a seguinte fórmula:
-- RANK é o rank da linha dentro do conjunto de resultados.
-- N é o número total de linhas no conjunto de resultados.
-- PERCENT_RANK = (RANK - 1) / (N - 1)
-- CUME_DIST(): Calcula a distribuição acumulada de um valor no conjunto de resultados. 
-- Representa a proporção de linhas que são menores ou iguais à linha atual. A fórmula é a seguinte:
-- CUME_DIST = (Número de linhas com valores <= linha atual) / (Número total de linhas)
-- Ambas as funções PERCENT_RANK() e CUME_DIST() são valiosas para entender a distribuição e
-- posição de pontos de dados dentro de um conjunto de dados, particularmente em cenários onde
-- você deseja comparar a posição de um valor específico com a distribuição geral de dados.

SELECT  
  order_id, 
  unit_price * quantity AS total_sale,
  ROUND(CAST(PERCENT_RANK() OVER (PARTITION BY order_id 
    ORDER BY (unit_price * quantity) DESC) AS numeric), 2) AS order_percent_rank,
  ROUND(CAST(CUME_DIST() OVER (PARTITION BY order_id 
    ORDER BY (unit_price * quantity) DESC) AS numeric), 2) AS order_cume_dist
FROM  
  order_details;

-- LAG(), LEAD()

-- LAG(): Permite acessar o valor da linha anterior dentro de um conjunto de resultados.
-- Isso é particularmente útil para fazer comparações com a linha atual ou identificar tendências
-- ao longo do tempo.
-- LEAD(): Permite acessar o valor da próxima linha dentro de um conjunto de resultados, 
--possibilitando comparações com a linha subsequente.
-- Exemplo: Ordenando os custos de envio pagos pelos clientes de acordo com suas datas de pedido:

SELECT 
  customer_id, 
  TO_CHAR(order_date, 'YYYY-MM-DD') AS order_date, 
  shippers.company_name AS shipper_name, 
  LAG(freight) OVER (PARTITION BY customer_id ORDER BY order_date DESC) AS previous_order_freight, 
  freight AS order_freight, 
  LEAD(freight) OVER (PARTITION BY customer_id ORDER BY order_date DESC) AS next_order_freight
FROM 
  orders
JOIN 
  shippers ON shippers.shipper_id = orders.ship_via;
