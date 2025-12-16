
user function estruturas()
    Local valor
    //condicionais
    //estruturas de repetição

    //Faça um programa que receba do usuário M ou F e informe se é masculino ou feminino ou se é inválido usando if e elseIf e else.

    valor := FwInputBox("Insira um dado")

    //com condicão senão se
    Do Case
        Case valor == 1
            MsgInfo("Digitou M", "resultado")
        Case valor == "F"
            MsgInfo("Digitou F", "resultado")
        Otherwise
            MsgInfo("Digitou outra coisa", "resultado")
    EndCase

return

user function condicionais()
    Local condicao := .T.
    Local condicao2 := .T.

    //simples
    If condicao
        //faz alguma coisa
    EndIf

    //com condicão senão
    If condicao
        //faz alguma coisa
    Else
        //faz alguma outra coisa
    EndIf

    condicao := .F.
    //com condicão senão se
    If condicao
        //faz alguma coisa
    ElseIf condicao2
        //faz alguma outra coisa diferente
    EndIf

    Do Case
        Case condicao1
            //faz alguma coisa
        Case condicao2
            //faz alguma outra coisa
        Otherwise
            //faz alguma outra coisa diferente
    EndCase

Return

//Faça um programa que receba do usuário M ou F e informe se é masculino ou feminino ou se é inválido usando do case e otherwise.
// entrada := FwInputBox("Digite um valor")

user function repeticao()
    Local nX := 0
    Local condicao := .T.

    // For nX := 2 to 20 step 2 // adiciona 2 a cada iteração
    //     //faz alguma coisa
    //     MsgInfo("Número " +cValToChar(nX)+ " é  par", "Resultado")
    //     // if nX %2 == 0
    //     //     MsgInfo(nX, "É par!" )
    //     // EndIf
    // Next
    nX := 0

    While condicao

        if nX == 10
            Exit
        EndIf

        nX ++
        if nX %2 == 0
            Loop
        EndIf
        MsgInfo("Mensagem Número " +cValToChar(nX), "Resultado")
    End


return

//Faça um loop que imprime os números pares de 0 a 10 usando o comando for com if

//Faça um loop que imprime os números pares de 0 a 10 usando o comando for com step

//Faça um loop com o comando while que imprime uma mensagem 10 vezes e saia do loop
//utilize a função conout
