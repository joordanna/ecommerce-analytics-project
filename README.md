# E-commerce Analytics Project

Projeto de análise de dados desenvolvido com Python, SQL e Power BI (em desenvolvimento), utilizando dados reais de e-commerce para investigar padrões de vendas, logística e experiência do cliente.

## Objetivo

O projeto foi construído com foco em:

* tratamento e preparação de dados;
* modelagem e consultas SQL;
* criação de métricas analíticas;
* investigação de comportamento do cliente;
* construção de uma base analítica para visualização em BI.

A proposta principal foi entender como fatores operacionais, principalmente logística e prazo de entrega, impactam a experiência do cliente.

---

# Tecnologias utilizadas

* Python
* Pandas
* MySQL
* SQL
* Power BI *(em desenvolvimento)*

---

# Estrutura do projeto

```text
├── notebooks/
│   ├── exploracao_dados.ipynb
│   ├── tratamento_dados.ipynb
│
├── sql/
│   ├── ddl.sql
│   ├── etl.sql
│   ├── analysis.sql
│
├── data/
│   ├── comercial_base.csv
│   ├── logistica_base.csv
│   ├── experiencia_base.csv
│
└── README.md
```

---

# Etapas do projeto

## 1. Tratamento de dados com Python

Durante a etapa de preparação dos dados foram realizados:

* tratamento de datas;
* padronização de tipos;
* análise de valores nulos;
* criação de variáveis derivadas;
* exportação das bases para CSV.

Também foram identificados problemas relacionados à importação dos dados no MySQL, principalmente envolvendo:

* tipos numéricos;
* campos de data;
* valores vazios;
* inconsistências entre CSV e estrutura SQL.

Esses ajustes fizeram parte da construção do processo ETL do projeto.

---

## 2. Modelagem SQL

Foram criadas três tabelas principais:

* comercial_base
* logistica_base
* experiencia_base

Além disso, foi criada uma view analítica consolidando informações comerciais, logísticas e de experiência do cliente.

---

## 3. Análises realizadas

As consultas SQL foram desenvolvidas com foco em perguntas de negócio.

### Perguntas analisadas

* O atraso impacta a avaliação?
* O tempo de entrega impacta a avaliação?
* Quais estados apresentam maior taxa de atraso?
* Quais categorias possuem pior avaliação?
* Qual é o ticket médio dos pedidos?
* O valor do pedido influencia a avaliação?

---

# Principais insights encontrados

* Pedidos atrasados apresentaram queda significativa na média de avaliação.
* Entregas muito lentas tiveram impacto muito maior na satisfação do cliente.
* A análise proporcional por estado mostrou diferenças relevantes entre volume absoluto e taxa de atraso.
* Algumas categorias apresentaram médias de avaliação consistentemente menores.
* O valor do pedido teve impacto menor na avaliação quando comparado aos fatores logísticos.

---

# Próximos passos

O próximo passo do projeto será a construção do dashboard no Power BI, utilizando a camada analítica desenvolvida no SQL.

A ideia é transformar as consultas e métricas criadas em visualizações interativas focadas em:

* desempenho comercial;
* eficiência logística;
* experiência do cliente.

---

# Sobre o projeto

Esse projeto foi desenvolvido como parte da minha evolução prática em análise de dados.

Mais do que construir consultas e gráficos, o foco foi entender o comportamento dos dados, investigar inconsistências e transformar informações brutas em análises úteis para tomada de decisão.
