
use ex9

CREATE DATABASE ex9
GO
CREATE TABLE editora (
codigo INT NOT NULL,
nome VARCHAR(30) NOT NULL,
site VARCHAR(40) NULL
PRIMARY KEY (codigo)
)
GO
CREATE TABLE autor (
codigo INT NOT NULL,
nome VARCHAR(30) NOT NULL,
biografia VARCHAR(100) NOT NULL
PRIMARY KEY (codigo)
)
GO
CREATE TABLE estoque (
codigo int Unique  NOT NULL,
nome VARCHAR(100) NOT NULL UNIQUE,
quantidade INT NOT NULL,
valor DECIMAL(7,2) NOT NULL CHECK(valor > 0.00),
codEditora INT NOT NULL,
codAutor INT NOT NULL
PRIMARY KEY (codigo)
FOREIGN KEY (codEditora) REFERENCES editora (codigo),
FOREIGN KEY (codAutor) REFERENCES autor (codigo)
)
GO




CREATE TABLE compra (
codigo INT NOT NULL,
codEstoque INT NOT NULL,
qtdComprada INT NOT NULL,
valor DECIMAL(7,2) NOT NULL,
dataCompra DATE NOT NULL
PRIMARY KEY (codigo, codEstoque, dataCompra)
FOREIGN KEY (codEstoque) REFERENCES estoque (codigo)
)
GO
INSERT INTO editora VALUES
(1,'Pearson','www.pearson.com.br'),
(2,'Civilização Brasileira',NULL),
(3,'Makron Books','www.mbooks.com.br'),
(4,'LTC','www.ltceditora.com.br'),
(5,'Atual','www.atualeditora.com.br'),
(6,'Moderna','www.moderna.com.br')
GO
INSERT INTO autor VALUES
(101,'Andrew Tannenbaun','Desenvolvedor do Minix'),
(102,'Fernando Henrique Cardoso','Ex-Presidente do Brasil'),
(103,'Diva Marilia Flemming','Professora adjunta da UFSC'),
(104,'David Halliday','Ph.D. da University of Pittsburgh'),
(105,'Alfredo Steinbruch','Professor de Matematica da UFRS e da
PUCRS'),
(106,'Willian Roberto Cereja','Doutorado em Linguistica Aplicada e
Estudos da Linguagem'),
(107,'William Stallings','Doutorado em Ciencias da Computacão pelo
MIT'),
(108,'Carlos Morimoto','Criador do Kurumin Linux')
GO
INSERT INTO estoque VALUES
(10001,'Sistemas Operacionais Modernos ',4,108.00,1,101),
(10002,'A Arte da Política',2,55.00,2,102),
(10003,'Calculo A',12,79.00,3,103),
(10004,'Fundamentos de Fisica I',26,68.00,4,104),
(10005,'Geometria Analitica',1,95.00,3,105),
(10006,'Gramática Reflexiva',10,49.00,5,106),
(10007,'Fundamentos de Fisica III',1,78.00,4,104),
(10008,'Calculo B',3,95.00,3,103)
GO
INSERT INTO compra VALUES
(15051,10003,2,158.00,'04/07/2024'),
(15051,10008,1,95.00,'04/07/2024'),
(15051,10004,1,68.00,'04/07/2024'),
(15051,10007,1,78.00,'04/07/2024'),
(15052,10006,1,49.00,'05/07/2024'),
(15052,10002,3,165.00,'05/07/2024'),
(15053,10001,1,108.00,'05/07/2024'),
(15054,10003,1,79.00,'06/08/2024'),
(15054,10008,1,95.00,'06/08/2024')

 use ex9
Consulte:

-- 1) Consultar nome, valor unitário, nome da editora e nome do autor dos livros do
-- estoque que foram vendidos. Não pode haver repetições.

select distinct es.nome, es.valor as Valor_Unitario , ed.nome as Nome_Editora , aut.nome
from estoque es inner join autor aut
on es.codAutor = es.codAutor
inner join editora ed
on es.codAutor = ed.codigo

group by es.codAutor , es.codEditora , es.codEditora, ed.codigo , es.nome,es.valor ,ed.nome,aut.nome 



-- 2) Consultar nome do livro, quantidade comprada e valor de compra da compra (O CÓDIGO 15051)

select es.nome , es.quantidade   
from estoque es inner join compra c
on es.codigo = c.codEstoque
where c.codigo ='15051'

group by es.nome ,es.quantidade, es.codigo,c.codEstoque,c.codigo




-- 3) Consultar Nome do livro e site da editora dos livros da Makron books (Caso o site
-- tenha mais de 10 dígitos, remover o www.).

select es.Nome,ed.site, 

case
--LEN == dimensiona o tamanho o campo
when (LEN(ed.site)>10) then

 SUBSTRING(ed.site,5,LEN(ed.site)) 

else

ed.site

end as Makron_books_semwww

from editora ed inner join estoque es
on ed.codigo = es.codEditora

where ed.site = 'www.mbooks.com.br'

--CASE == Parecido com IF , vai no select mesmo
--Len == pega o tamanho da coluna com suas quantidade de caracteres e converte para int

-- 4) Consultar nome do livro e Breve Biografia do David Halliday
select  es.nome , aut.biografia
from estoque es inner join autor aut
on aut.codigo = es.codAutor
where aut.nome = 'David Halliday'


-- 5) Consultar código de compra e quantidade comprada do livro Sistemas Operacionais Modernos

select  c.codigo , es.quantidade
from estoque es inner join compra c
on es.codigo = c.codEstoque


-- 6) Consultar quais livros não foram vendidos (QUE ESTÃO NO ESTOQUE)

select c.codigo,es.Nome    
from estoque es left outer join compra c
on es.codigo = c.codEstoque
where c.codigo is null

--Left outer join : Preserva dados á esquerda da tabela pretendida , fazendo com que todos os valores
-- que não se concatem se preencham com valores null

-- 7) Consultar quais livros foram vendidos e não estão cadastrados. Caso o nome dos
-- livros termine com espaço, fazer o trim apropriado.

select c.codigo,es.Nome , 
case 
when(es.nome<>(rtrim(es.nome))) then

rtrim(es.nome)  

else

es.nome
end as nome_livro

from compra c left outer join estoque es
on es.codigo = c.codEstoque
where c.codigo is not null and es.codigo is null


-- 8) Consultar Nome e site da editora que não tem Livros no estoque (Caso o site tenha
-- mais de 10 dígitos, remover o www.)

select ed.Nome,ed.site, 

case
--LEN == dimensiona o tamanho o campo
when (LEN(ed.site)>10) then

 SUBSTRING(ed.site,5,LEN(ed.site)) --Começa do 5 elemento até o fim do tamanho , contando a partir da 5 posição

else

ed.site

end as Nome_site_sem_www

from editora ed left outer join estoque es
on ed.codigo = es.codEditora

where es.codigo is null


-- 9) Consultar Nome e biografia do autor que não tem Livros no estoque (Caso a
-- biografia inicie com Doutorado, substituir por Ph.D.)


select aut.Nome,aut.biografia, 

case
--LEN == dimensiona o tamanho o campo
when (aut.biografia like 'Doutorado%') then

'Ph.D ' +SUBSTRING(aut.biografia,10,len(aut.biografia)) --Rendundância semântica , apenas para contextualizar

else

aut.biografia

end as Doutor_para_ph_D

from autor aut left join estoque es
on aut.codigo = es.codAutor
where es.codigo is null



-- 10) Consultar o nome do Autor, e o maior valor de Livro no estoque. Ordenar por valor
-- descendente

select aut.nome , max(es.valor) as maiores_valores
from autor aut left outer join estoque es
on aut.codigo = es.codAutor

group by aut.nome,aut.codigo,es.valor
order by es.valor desc

--Regra do group by = só coloque colunas onde não estão com funções de agregação ,
-- Nesse caso es.valor não entra


-- 11) Consultar o código da compra, o total de livros comprados e a soma dos valores
-- gastos. Ordenar por Código da Compra ascendente.
-- Count conta a quantidade de linhas
select c.codigo , sum(c.qtdComprada) as quantidade_comprada , sum(c.valor) as Valores_Gastos
from compra c

group by c.codigo
order by c.codigo asc


-- 12) Consultar o nome da editora e a média de preços dos livros em estoque. Ordenar
-- pela Média de Valores ascendente.

select ed.nome , avg(es.valor) as media_preco
from editora ed left outer join estoque es
on ed.codigo = es.codEditora
where es.valor is not null
group by ed.nome , ed.codigo,es.codEditora

order by media_preco asc


--- caso eu queira ter sem médias nulas , tirar valores nulos 

-- 13) Consultar o nome do Livro, a quantidade em estoque o nome da editora, o site da
-- editora (Caso o site tenha mais de 10 dígitos, remover o www.), criar uma coluna
-- status onde:
-- Caso tenha menos de 5 livros em estoque, escrever Produto em Ponto de Pedido
-- Caso tenha entre 5 e 10 livros em estoque, escrever Produto Acabando
-- Caso tenha mais de 10 livros em estoque, escrever Estoque Suficiente
-- A Ordenação deve ser por Quantidade ascendente.

select es.nome as Nome_Livro , es.quantidade , ed.nome , ed.site, 

case

when((len(ed.site)>10)) then

Substring(ed.site,5,len(ed.site))

else
ed.site

end as site_maior_10,
case

when(es.quantidade<5)then

'Produto em Ponto de Pedido'

when(es.quantidade>= 5 and es.quantidade<=10)then


'Produto Acabando'

when(es.quantidade>10)then

	'Estoque Suficiente'
	
	end as status

from editora ed left outer join estoque es 
on ed.codigo = es.codEditora
order by es.quantidade asc


-- 14) Para montar um relatório, é necessário montar uma consulta com a seguinte saída:
-- Código do Livro, Nome do Livro, Nome do Autor, Info Editora (Nome da Editora + Site)
-- de todos os livros
-- Só pode concatenar sites que não são nulos

select es.codigo,es.nome,aut.nome,
case

when(ed.site is not null) then

ed.nome + ' + ' + ed.site

else
ed.nome
end as info_Editora

from estoque es left outer join autor aut
on aut.codigo = es.codAutor
left outer join  editora ed
on ed.codigo = es.codEditora


--Utilizar sempre a tabela principal como base de conexão join , aqui no caso o estoque


-- 15) Consultar Codigo da compra, quantos dias da compra até hoje e quantos meses da
-- compra até hoje

select distinct c.codigo , datediff(day,c.dataCompra, GETDATE())as qtd_dias ,
datediff(month,c.dataCompra,getdate()) as qtd_meses
from compra c




--DateDiff (tipo(mes , ano , dia , sei lá) , data_inicial, data_final

-- pode colocar também a data que está em uma coluna 

--getdate() = pega o dia de hoje
-- datediff(day(tipo),-1,getdate()) pega o dia que foi ontem
--date diff(day,1,getdate()) pega o amanha

--distinct : remove duplicatas de linhas iguais e mantém o que é diferente

-- 16) Consultar o código da compra e a soma dos valores gastos das compras que somam
-- mais de 200.00

select c.codigo ,sum(c.valor) as soma
from compra c

group by c.codigo
having sum(c.valor)> 200 

--Having aplica condição na função de agregação , vira tipo um se , se (c.valor)>200 ele permite exibir(select) , usar depois do group by no código 
-- para EXIBIR É necessário colocar no select a função de agregação , mesmo utilizando o having

