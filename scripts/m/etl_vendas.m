// Consulta: Vendas
// Requer o parâmetro PastaDados (pasta da base, com barra no final)
let
    Fonte = Csv.Document(
        File.Contents(PastaDados & "dataset.csv"),
        [Delimiter = ";", Columns = 14, Encoding = 65001, QuoteStyle = QuoteStyle.None]
    ),
    Cabecalhos = Table.PromoteHeaders(Fonte, [PromoteAllScalars = true]),
    Tipos = Table.TransformColumnTypes(
        Cabecalhos,
        {
            {"ID_Pedido", type text}, {"Data_Pedido", type date}, {"ID_Cliente", type text},
            {"Segmento", type text}, {"Regiao", type text}, {"Pais", type text},
            {"Product ID", type text}, {"Categoria", type text}, {"SubCategoria", type text},
            {"Total_Vendas", type number}, {"Quantidade", Int64.Type},
            {"Desconto", Percentage.Type}, {"Lucro", type number}, {"Prioridade", type text}
        },
        "pt-BR"
    )
in
    Tipos