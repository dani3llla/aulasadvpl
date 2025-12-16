//você vai simular uma loja de móveis.
// Faça uma função que deve perguntar o nome do comprador e dê as boas vindas pra ele
// Em seguida deve perguntar que móvel irá comprar
// Qual o valor do móvel
// Quantas parcelas
// E por fim deve apresentar o valor total da compra e o valor da parcela e as datas de cada parcela, considerando que a primeira parcela deve ser paga no ato da compra e as demais de 30 em 30 dias.
// OBS: Não precisa de banco de dados, apenas use variáveis
user function desafio()
    local nome As Character
    local movel As Character
    local valor As Numeric
    local parcelas As Numeric
    local valor_parcela As Numeric
    Local i As Numeric
    Local datas_parcelas As Character

    nome := FwInputBox("Olá!! Qual o seu nome?")
    MsgInfo("Seja bem vindo " + nome, "Saudação")
    movel := FwInputBox("Qual móvel gostaria de comprar?")
    valor := Val(FwInputBox(" Qual o valor do móvel?"))

    parcelas := Val(FwInputBox("Quantas parcelas?"))
    valor_parcela := valor / parcelas

    datas_parcelas := "As datas das parcelas são: "

    For i := 1 To parcelas
        datas_parcelas := datas_parcelas + " " + DToC(Date() + i*30)
    Next

    MsgInfo("O total da sua compra de " + movel + " é de R$ " + cValToChar(valor) + "." , "resultado")
    MsgInfo("A compra foi dividida em " + cValToChar(parcelas) + ;
    "  de R$ " + cValToChar(valor_parcela)+ "." , "resultado")
    MsgInfo(datas_parcelas, "resultado")
return