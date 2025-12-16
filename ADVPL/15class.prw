#include "protheus.ch"

Class MyClass
    Data contador

    Method New() Constructor
    Method Saudacao()
    Method Contagem()

EndClass

Method New() Class MyClass
    Self:contador := 0
Return Self

Method Saudacao( nome ) Class MyClass
    self:contador++
    MsgInfo("Ola " + nome + "!","ola")
Return

Method Contagem( nome ) Class MyClass
    MsgInfo("Foram feitas " + cValToChar(self:contador) + " saudações!","ola")
Return


user function class()
    Local oObject := MyClass():New()

    oObject:Saudacao("Izac")
    oObject:Saudacao("Vivi")
    oObject:Saudacao("Liu")

    oObject:Contagem()


return