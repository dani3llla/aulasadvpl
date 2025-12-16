// Variável Public para o contador de acessos globais
Public totalAcessos := 0

User Function controleAcessos()

    entrada()
    entrada()
    totalAcessos := contadorTerminal
Return

Static Function entrada()
    Local entrada

    Private ultimoID

    While .T.
        entrada := FwInputBox( "Digite o seu ID ou Q para sair:" )
        If entrada == "Q"
            Exit
        EndIf

        registraAcesso( entrada )
    EndDo

    consultaUltimoID()
    totalAcessos()
return

// Função que registra o acesso
Static Function registraAcesso( cID )
    Local localID := cID
    Static contadorTerminal := 0

    // Incrementando contadores
    contadorTerminal += 1
    totalAcessos += 1

    // Armazenando o último ID registrado
    ultimoID := localID

    msgInfo( "Acesso registrado para o ID: " + localID )
    msgInfo( "Contador de acessos neste terminal: " + Str( contadorTerminal ) )
    msgInfo( "Contador total de acessos: " + Str( totalAcessos ) )

Return

// Função que consulta o último ID registrado (variável Private)
Static Function consultaUltimoID()

    If Type( "ultimoID" ) == "C"
        msgInfo( "Último ID registrado foi: " + ultimoID )
    Else
        msgInfo( "Nenhum ID foi registrado ainda." )
    EndIf

Return

// Função para exibir o total de acessos globais
Static Function totalAcessos()
    msgInfo( "Total de acessos globais: " + Str( totalAcessos ) )
Return
