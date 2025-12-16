
User Function logical()
    Local verdadeiro := .T.
    Local falso := .F. As Logical
    Local condicao As Logical
    Local variavel1 := .T.
    Local variavel2 := .T.
    Local variavel3 := .T.

    resultado := variavel1 .And. !(!variavel2) .And. ( variavel3 .Or. variavel3)

    resultado := !(variavel1 .And. variavel2 .And. variavel3)

    // operacoes lógicas
    condicao := verdadeiro .and. falso
    MsgInfo( condicao, "condicao := verdadeiro .and. falso")

    condicao := verdadeiro .or. falso
    MsgInfo( condicao, "condicao := verdadeiro .or. falso")

    condicao := !verdadeiro
    MsgInfo( condicao, "condicao := !verdadeiro")

    condicao := .not.falso
    MsgInfo( condicao, "condicao := .not.falso")

    condicao := verdadeiro == falso
    MsgInfo( condicao, "condicao := verdadeiro == falso")

    condicao := verdadeiro != verdadeiro
    MsgInfo( condicao, "condicao := verdadeiro != verdadeiro")

    condicao := ( verdadeiro .and. falso ) .Or. !( verdadeiro .or. falso)
    MsgInfo( condicao, "condicao := ( verdadeiro .and. falso ) .Or. !( verdadeiro .or. falso)")

    condicao := "A" == "B"
    MsgInfo( condicao, '"A" == "B"')

    condicao := 6 > 5
    MsgInfo( condicao, 'condicao := 6 > 5')

Return

//Faça uma expressão com no mínimo 3 operadores lógicos e 3 variáveis
//que seja avaliada para verdadeiro e outra para falso.