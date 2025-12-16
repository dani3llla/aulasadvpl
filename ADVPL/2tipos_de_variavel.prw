#include 'protheus.ch'
user function tipos()
    // Tipo Logical
    Local lVariavel := .F. as Logical
    Private lVariavel := .F. as Logical

    // Tipo Character
    Local cVariavel := "" as character

    // Tipo Numeric
    Local nVariavel := 0 as numeric

    //Tipo Date
    Local dVariavel := Date() as date

    //Tipo Array
    Local aVariavel := {"Teste", 1, .T., Date()} as array

    //Tipo Object
    Local oVariavel := TRect():New(0,0,10,10) as Object

    //Tipo CodeBlock
    Local bVariavel := {|| MsgInfo("Teste"), MsgInfo("Segunda instrução")} as CodeBlock

    Eval(bVariavel)

    VarInfo("lVariavel", lVariavel)
    VarInfo("cVariavel", cVariavel)
    VarInfo("nVariavel", nVariavel)
    VarInfo("dVariavel", dVariavel)
    VarInfo("aVariavel", aVariavel)
Return
