-- 1. Obter todas as colunas das tabelas Clientes, Pedidos e Fornecedores

-- 2. Obter todos os Clientes em ordem alfabética por país e nome

-- 3. Obter os 5 pedidos mais antigos

-- 4. Obter a contagem de todos os Pedidos feitos durante 1997

-- 5. Obter os nomes de todas as pessoas de contato onde a pessoa é um gerente, em ordem alfabética

-- 6. Obter todos os pedidos feitos em 19 de maio de 1997

-- 1 Esse comando é de qual subconjunto?
SELECT * FROM customers WHERE country='Mexico';

-- 2 Esse comando é de qual subconjunto?

INSERT INTO customers VALUES ('ALFKI', 'Alfreds Futterkiste', 'Maria Anders', 'Sales Representative', 'Obere Str. 57', 'Berlin', NULL, '12209', 'Germany', '030-0074321', '030-0076545');
INSERT INTO customers VALUES ('ANATR', 'Ana Trujillo Emparedados y helados', 'Ana Trujillo', 'Owner', 'Avda. de la Constitución 2222', 'México D.F.', NULL, '05021', 'Mexico', '(5) 555-4729', '(5) 555-3745');
INSERT INTO customers VALUES ('ANTON', 'Antonio Moreno Taquería', 'Antonio Moreno', 'Owner', 'Mataderos  2312', 'México D.F.', NULL, '05023', 'Mexico', '(5) 555-3932', NULL);
INSERT INTO customers VALUES ('AROUT', 'Around the Horn', 'Thomas Hardy', 'Sales Representative', '120 Hanover Sq.', 'London', NULL, 'WA1 1DP', 'UK', '(171) 555-7788', '(171) 555-6750');
INSERT INTO customers VALUES ('BERGS', 'Berglunds snabbköp', 'Christina Berglund', 'Order Administrator', 'Berguvsvägen  8', 'Luleå', NULL, 'S-958 22', 'Sweden', '0921-12 34 65', '0921-12 34 67');

-- 3 Esse comando é de qual subconjunto?

CREATE TABLE suppliers (
    supplier_id smallint NOT NULL,
    company_name character varying(40) NOT NULL,
    contact_name character varying(30),
    contact_title character varying(30),
    address character varying(60),
    city character varying(15),
    region character varying(15),
    postal_code character varying(10),
    country character varying(15),
    phone character varying(24),
    fax character varying(24),
    homepage text
);

-- 4 Esse comando é de qual subconjunto?

SET statement_timeout = 0;
SET lock_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET client_min_messages = warning;

-- 5 Pratique com dados de exemplo: Use um banco de dados de exemplo para praticar 
-- suas consultas e testar diferentes cenários.
-- Principais comandos da DQL

-- SELECT: O comando mais fundamental em DQL, usado para selecionar dados de uma ou mais tabelas.

SELECT * FROM customers;
select contact_name, city from customers;

-- DISTINCT: Usado com SELECT para retornar apenas valores distintos.

select country from customers;
select distinct country from customers;
select count(distinct country) from customers;

-- WHERE: Usado para filtrar.

-- Seleciona todos os clientes do México
SELECT * FROM customers WHERE country='Mexico';
-- Seleciona clientes com ID específico
SELECT * FROM customers WHERE customer_id='ANATR';
-- Utiliza AND para múltiplos critérios
SELECT * FROM customers WHERE country='Germany' AND city='Berlin';
-- Utiliza OR para mais de uma cidade
SELECT * FROM customers WHERE city='Berlin' OR city='Aachen';
-- Utiliza NOT para excluir a Alemanha
SELECT * FROM customers WHERE country<>'Germany';
-- Combina AND, OR e NOT
SELECT * FROM customers WHERE country='Germany' AND (city='Berlin' OR city='Aachen');
-- Exclui clientes da Alemanha e EUA
SELECT * FROM customers WHERE country<>'Germany' AND country<>'USA';

-- Mais operadores

-- Os operadores de comparação no SQL são essenciais para filtrar registros em consultas
-- com base em condições específicas. Vamos examinar cada um dos operadores que
-- você mencionou (<, >, <=, >=, <>) com exemplos práticos. 
-- Suponhamos que temos uma tabela chamada products com uma coluna unit_price para o preço dos produtos
-- e uma coluna units_in_stock para o número de itens em estoque.

-- Operador < (Menor que)
-- Seleciona todos os produtos com preço menor que 20

SELECT * FROM products
WHERE unit_price < 20;

-- Operador > (Maior que)
-- Seleciona todos os produtos com preço maior que 100

SELECT * FROM products
WHERE unit_price > 100;

-- Operador <= (Menor ou igual a)

-- Seleciona todos os produtos com preço menor ou igual a 50
SELECT * FROM products
WHERE unit_price <= 50;

-- Operador >= (Maior ou igual a)
-- Seleciona todos os produtos com quantidade em estoque maior ou igual a 10

SELECT * FROM products
WHERE units_in_stock >= 10;

-- Operador <> (Diferente de)

-- Seleciona todos os produtos cujo preço não é 30
SELECT * FROM products
WHERE unit_price <> 30;

-- Combinação de Operadores
-- Você também pode combinar vários operadores em uma única consulta para criar condições mais específicas:

-- Seleciona todos os produtos com preço entre 50 e 100 (exclusive)
SELECT * FROM products
WHERE unit_price >= 50 AND unit_price < 100;

-- Seleciona todos os produtos com preço fora do intervalo 20 a 40
SELECT * FROM products
WHERE unit_price < 20 OR unit_price > 40;

-- Is null and is not null: Usado em conjunto com o where para criar regras mais complexas de filtro nos registros.

SELECT * FROM customers
WHERE contact_name is Null;

SELECT * FROM customers
WHERE contact_name is not null;

-- LIKE

-- Nome do cliente começando com "a":
SELECT * FROM customers
WHERE contact_name LIKE 'a%';

-- Para tratar as strings como maiúsculas ou minúsculas em uma consulta SQL
-- você pode usar as funções UPPER() ou LOWER(), respectivamente.

-- Para encontrar nomes que começam com "a" em maiúscula ou minúscula:
SELECT * FROM customers
WHERE LOWER(contact_name) LIKE 'a%';

-- Essa consulta converte todo o contact_name para minúsculas antes de fazer a comparação
-- o que torna a busca insensível a maiúsculas e minúsculas.

-- Para encontrar nomes que começam com "A" em maiúscula:

SELECT * FROM customers
WHERE UPPER(contact_name) LIKE 'A%';

-- Essa consulta converte todo o contact_name para maiúsculas antes de fazer a comparação,
-- garantindo que a busca seja insensível a maiúsculas e minúsculas.
-- Usar UPPER() ou LOWER() é uma prática comum para garantir que as condições
-- aplicadas em campos de texto não sejam afetadas por diferenças de capitalização nas entradas de dados.

-- Nome do cliente terminando com "a":
SELECT * FROM customers
WHERE contact_name LIKE '%a';

-- Nome do cliente que possui "or" em qualquer posição:
SELECT * FROM customers
WHERE contact_name LIKE '%or%';

-- Nome do cliente com "r" na segunda posição:
SELECT * FROM customers
WHERE contact_name LIKE '_r%';

-- Nome do cliente que começa com "A" e tem pelo menos 3 caracteres de comprimento:
SELECT * FROM customers
WHERE contact_name LIKE 'A_%_%';

-- Nome do contato que começa com "A" e termina com "o":
SELECT * FROM customers
WHERE contact_name LIKE 'A%o';

-- Nome do cliente que NÃO começa com "a":
SELECT * FROM customers
WHERE contact_name NOT LIKE 'A%';

-- Usando o curinga [charlist] (SQL server)
SELECT * FROM customers
WHERE city LIKE '[BSP]%';

-- Usando o curinga Similar To (Postgres)
SELECT * FROM customers
WHERE city SIMILAR TO '(B|S|P)%';

-- Usando o MySQL (coitado, tem nada)
SELECT * FROM customers
WHERE (city LIKE 'B%' OR city LIKE 'S%' OR city LIKE 'P%');

-- Operador IN

-- localizado na "Alemanha", "França" ou "Reino Unido":
SELECT * FROM customers
WHERE country IN ('Germany', 'France', 'UK');

-- NÃO localizado na "Alemanha", "França" ou "Reino Unido":
SELECT * FROM customers
WHERE country NOT IN ('Germany', 'France', 'UK');

-- Só para dar um gostinho de uma subqueyr... Seleciona todos os clientes que são dos mesmos países que os fornecedores:

SELECT * FROM customers
WHERE country IN (SELECT country FROM suppliers);

-- Exemplo com BETWEEN
SELECT * FROM products
WHERE unit_price BETWEEN 10 AND 20;

-- Exemplo com NOT BETWEEN
SELECT * FROM products
WHERE unit_price NOT BETWEEN 10 AND 20;

-- Seleciona todos os produtos com preço ENTRE 10 e 20. Adicionalmente, não mostra produtos com CategoryID de 1, 2 ou 3:
SELECT * FROM products
WHERE (unit_price BETWEEN 10 AND 20) AND category_id NOT IN (1, 2, 3);

-- --selects todos os produtos entre 'Carnarvon Tigers' e 'Mozzarella di Giovanni':
select * from products
where product_name between 'Carnarvon Tigers' and 'Mozzarella di Giovanni'
order by product_name;

--Selecione todas as ordens BETWEEN '04-July-1996' e '09-July-1996':
select * from orders
where order_date between '07/04/1996' and '07/09/1996';

-- Tangente sobre diferentes bancos

-- O comando SQL que você mencionou é específico para PostgreSQL e não necessariamente 
-- padrão em todos os SGBDs (Sistemas de Gerenciamento de Banco de Dados). 
-- Cada SGBD pode ter funções e formatos de data ligeiramente diferentes.
-- No entanto, a estrutura básica do comando SELECT e a 
-- cláusula WHERE usando BETWEEN são bastante universais.

-- Aqui estão algumas variantes para outros SGBDs populares:

-- SQL Server
-- Para formatar datas em SQL Server, você usaria a função CONVERT ou FORMAT (a partir do SQL Server 2012):
-- Usando CONVERT
SELECT CONVERT(VARCHAR, order_date, 120) FROM orders
WHERE order_date BETWEEN '1996-04-07' AND '1996-09-07';

-- Usando FORMAT
SELECT FORMAT(order_date, 'yyyy-MM-dd') FROM orders
WHERE order_date BETWEEN '1996-04-07' AND '1996-09-07';

-- MySQL
-- MySQL utiliza a função DATE_FORMAT para formatar datas: 

SELECT DATE_FORMAT(order_date, '%Y-%m-%d') FROM orders
WHERE order_date BETWEEN '1996-04-07' AND '1996-09-07';

-- Oracle
-- Oracle também usa a função TO_CHAR como PostgreSQL para formatação de datas:

SELECT TO_CHAR(order_date, 'YYYY-MM-DD') FROM orders
WHERE order_date BETWEEN TO_DATE('1996-04-07', 'YYYY-MM-DD') AND TO_DATE('1996-09-07', 'YYYY-MM-DD');

-- SQLite
-- SQLite não tem uma função dedicada para formatar datas,
-- mas você pode usar funções de string para manipular formatos de data padrão:

SELECT strftime('%Y-%m-%d', order_date) FROM orders
WHERE order_date BETWEEN '1996-04-07' AND '1996-09-07';

