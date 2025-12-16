// Descrição do Desafio
// Estrutura da Interface:

// Use um MSDialog como contêiner principal.
// Adicione um TFolder com duas abas:
// Aba 1: Dados Pessoais
// Aba 2: Dados Acadêmicos
// Aba 1 - Dados Pessoais:

// Adicione os seguintes campos:
// Nome (TGet): Campo de texto para o nome do aluno.
// email (TGet): Campo para o e-mail do aluno.
// Validações:
// Nome não pode estar vazio.
// email deve possui
// Aba 2 - Dados Acadêmicos:

// Adicione os seguintes campos:
// Curso (TComboBox): Campo de seleção para o curso do aluno (ex.: Administração, Engenharia, Medicina).
// Nome da escola (TGet): Campo de texto para o nome da escola.
// Botão Salvar:

// Adicione um botão Salvar que, ao ser clicado, exibe as informações da mátricula
// Dica: Use MsgInfo() para exibir a mensagem.






















Static Function CadastroAluno()
    Local oDlg, oFolder, oGetNome, oGetIdade, oComboCurso, oGroupAtivo, oBtnSalvar
    Local cNome := Space(50)
    Local nIdade := 0
    Local aCursos := {"Administração", "Engenharia", "Medicina"}
    Local cCurso := aCursos[1]
    Local lAtivo := .T.

    // Criação do MSDialog
    oDlg := MSDialog():New(180, 180, 550, 700, "Cadastro de Aluno",,,,,,,,,.T.)

    // Criação do TFolder com duas abas
    oFolder := TFolder():New(10, 10, {"Dados Pessoais", "Dados Acadêmicos"},, oDlg,,,,.T.,,200,40 )

    // Aba 1: Dados Pessoais
    oGetNome := TGet():New(20, 20, bSetGet(cNome), oFolder:aDialogs[1], 200, 20, "@!", {|| !Empty(cNome)},,,,,,.T.)
    oGetIdade := TGet():New(60, 20, bSetGet(nIdade), oFolder:aDialogs[1], 200, 20, "@N", {|| nIdade > 0},,,,,,.T.)
    TSay():New(20, 10, {|| "Nome:"}, oFolder:aDialogs[1], , , , , , , , .T.)
    TSay():New(60, 10, {|| "Idade:"}, oFolder:aDialogs[1], , , , , , , , .T.)

    // Aba 2: Dados Acadêmicos
    oComboCurso := TComboBox():New(20, 20, bSetGet(cCurso), aCursos, 200, 20, oFolder:aDialogs[2], , , , , , .T.)
    oGroupAtivo := TGroup():New(60, 20, 200, 40, "Matrícula Ativa", oFolder:aDialogs[2], , , .T.)
    TRadio():New(60, 20, {|| "Sim"}, oGroupAtivo, , , {|| lAtivo := .T.})
    TRadio():New(100, 20, {|| "Não"}, oGroupAtivo, , , {|| lAtivo := .F.})

    // Botão Salvar
    oBtnSalvar := TButton():New(10, 200, "Salvar", oDlg, {|| SalvarCadastro(cNome, nIdade, cCurso, lAtivo)})

    // Ativa a interface
    oDlg:Activate()
Return

// Função para salvar o cadastro com validações simples
Static Function SalvarCadastro(cNome, nIdade, cCurso, lAtivo)
    If Empty(cNome)
        MsgInfo("Nome não pode estar vazio", "Erro")
    ElseIf nIdade <= 0
        MsgInfo("Idade inválida. Deve ser maior que zero.", "Erro")
    Else
        MsgInfo("Cadastro salvo com sucesso!", "Sucesso")
    EndIf
Return