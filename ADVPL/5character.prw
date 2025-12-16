
//function u_character
User Function Character()
    Local cVariavel1
    Local cVariavel2 As Character
    Local cVariavel3 := "meuvalor" As Character
    Local resultado

    cVariavel1 := "Teste"

    MsgInfo( cVariavel1, "Resultado" )

    cVariavel1 := "1"
    cVariavel2 := "2"
    cVariavel3 := "A"

    resultado := cVariavel1 + cVariavel2
    MsgInfo( resultado, "Resultado" )

    resultado := cVariavel1 == cVariavel2
    MsgInfo( resultado, "Resultado" )

    resultado := cVariavel1 + cVariavel3
    MsgInfo( resultado, "Resultado" )
    cVariavel3 := "123"

    resultado := cVariavel1 $ cVariavel3
    MsgInfo( resultado, "Resultado" )

    cVariavel1 := "ABC"
    cVariavel2 := "ABCD"

    resultado := cVariavel1 = cVariavel2
    MsgInfo( resultado, "Resultado" )

    resultado := cVariavel2 = cVariavel1
    MsgInfo( resultado, "Resultado" )

    resultado := cVariavel2 != cVariavel1
    MsgInfo( resultado, "Resultado" )

    resultado := !(cVariavel2 == cVariavel1)
    MsgInfo( resultado, "Resultado" )

Return

User Function Charact2()

    Local resultado
    Local cortado

    resultado := FwInputBox("Insira um e-mail")
    // izac.ciszevski@totvs.com.br
    // At
    // SubStr
    cortado := SubStr(resultado, 1, At("@", resultado) -1 )
    MsgInfo( cortado, "Resultado" )
    // MsgInfo( cortado, "Resultado" )

Return
// Faça um programa que receba o nome do usuário e transforme para maiúscula e minúscula.
// Upper Lower

//Faça um programa que receba um e-mail e apresente o nome antes do arroba.
// SubStr

// Faça um programa que receba uma string e retorne a string invertida.
// for
// Len

// Faça um programa que receba uma string e retorne a string invertida.
