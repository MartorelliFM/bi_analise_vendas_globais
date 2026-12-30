# 📊 Análise de Vendas Globais

!\[Power BI](https://img.shields.io/badge/Power%20BI-F2C811?logo=powerbi\&logoColor=black)
!\[Power Query](https://img.shields.io/badge/Power%20Query-M-217346)
!\[DAX](https://img.shields.io/badge/DAX-medidas-14324A)

## Problema de negócio

A empresa vende em vários países e precisa acompanhar o desempenho das vendas, os descontos concedidos e o valor das compras para apoiar decisões comerciais.

## Dashboard

!\[Visão Geral do dashboard](assets/screenshots/visao\_geral.png)

## Principais indicadores

|Indicador|Resultado|
|-|-|
|Faturamento|12,64 milhões|
|Pedidos|25.035|
|Valor médio por pedido|504,99|
|Desconto médio por item|14,29%|

## Perguntas e respostas

|Pergunta|Resposta|
|-|-|
|Qual é o faturamento total?|12,64 milhões|
|Como os pedidos se distribuem entre as categorias?|Suprimentos aparece em mais pedidos (cerca de 19 mil), seguida por Tecnologia e Móveis (cerca de 8 mil cada)|
|Qual é o volume de pedidos por país e prioridade?|Os Estados Unidos lideram, com cerca de 5 mil pedidos, a maioria de prioridade média|
|Quais subcategorias têm os maiores descontos?|Tables (29,07%), Binders (17,92%) e Machines (16,96%)|
|Onde o valor médio por pedido é mais alto?|O mapa destaca os 10 primeiros países, considerando apenas os que têm ao menos 30 pedidos|

## Recomendação

O desconto médio de **Tables** (29,07%) é cerca do dobro da média geral (14,29%). Vale revisar a política de desconto dessa subcategoria, após avaliar o efeito sobre o lucro e o volume vendido.

## Solução técnica

* **Power Query:** importação da base, tipagem no padrão pt-BR e parâmetro `PastaDados` para o caminho dos arquivos.
* **Modelagem:** tabela de vendas relacionada a uma tabela calendário.
* **DAX:** medidas de faturamento, pedidos, desconto, valor médio e margem.
* **Versionamento:** formato Power BI Project (`.pbip`).

## Estrutura do repositório

```
├── assets/
│   ├── backgrounds/    # fundo do dashboard
│   └── screenshots/    # capturas de tela
├── data/               # base local (não versionada)
├── reports/            # projeto do Power BI (.pbip)
└── scripts/
    ├── dax/            # medidas e calendário
    └── m/              # código do Power Query
```

## Como executar

A base pertence a um curso e **não está incluída**. Para atualizar os dados, é preciso ter o arquivo `dataset.csv`.

1. Clone o repositório.
2. Coloque o `dataset.csv` na pasta `data/`.
3. Abra `reports/analise\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\_vendas.pbip` no Power BI Desktop.
4. Em **Gerenciar Parâmetros**, ajuste `PastaDados` para a sua pasta `data\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\` (com a barra no final).
5. Clique em **Atualizar**.

## Próximos passos

* Analisar a relação entre desconto, volume e lucro.
* Comparar os resultados com o ano anterior.

## Créditos

Projeto desenvolvido a partir de um exercício do curso **Microsoft Power BI Para Business Intelligence e Data Science**, da **Data Science Academy**.

Além do proposto, o projeto inclui versionamento em `.pbip`, parâmetro para o caminho dos dados, mínimo de 30 pedidos no ranking de países e uma recomendação sobre descontos.

