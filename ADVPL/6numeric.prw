
User Function numeric()
    Local nVariavel3 := 0 As Numeric
    Local resultado

    resultado := 1 + 1 -6
    MsgInfo( resultado, "Resultado" )

    resultado := (10*10)/(4/2)
    MsgInfo( resultado, "Resultado" )

    resultado := 3%2
    MsgInfo( resultado, "Resultado" )

    resultado := 10^2 + 10**2
    MsgInfo( resultado, "Resultado" )

    resultado := nVariavel3++
    MsgInfo( resultado, "Resultado" )

    resultado := ++nVariavel3
    MsgInfo( resultado, "Resultado" )

    resultado := nVariavel3--
    MsgInfo( resultado, "Resultado" )

    resultado := (2 > 1) .And. (4 < 3) .Or. (5 == 5) .And. .Not. (6 <= 5) .And. !(8 >= 10) .Or. (9 != 10)
    MsgInfo( resultado, "Resultado" )

Return

// <	Comparação Menor
// >	Comparação Maior
// ==	Comparação Exatamente Igual (para caracteres)
// <=	Comparação Menor ou Igual
// >=	Comparação Maior ou Igual
// <> ou !=	Comparação Diferente
