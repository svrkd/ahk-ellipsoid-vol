#Requires AutoHotkey v2.0
#SingleInstance Force

; Alt+V: calcula o volume elipsoide da medida selecionada e a substitui
; por ela mesma acrescida do volume calculado.
!v::VolumeElipsoide()

VolumeElipsoide() {
    original := ClipboardAll()
    A_Clipboard := ""
    Send("^c")
    if !ClipWait(1) {
        A_Clipboard := original
        return
    }

    texto := A_Clipboard
    A_Clipboard := original          ; restaura o clipboard o quanto antes

    textoAparado := Trim(texto, " `t`r`n")

    padrao := "^(\d+(?:[.,]\d+)?)\s*[xX]\s*(\d+(?:[.,]\d+)?)\s*[xX]\s*(\d+(?:[.,]\d+)?)\s*(mm|cm|m)?$"
    if !RegExMatch(textoAparado, padrao, &m)
        return                        ; não bateu com o padrão: nada acontece

    n1 := Number(StrReplace(m[1], ",", "."))
    n2 := Number(StrReplace(m[2], ",", "."))
    n3 := Number(StrReplace(m[3], ",", "."))
    unidade := m[4] != "" ? m[4] : "cm"
    medidaTexto := m[4] != "" ? textoAparado : textoAparado " cm"

    volume := n1 * n2 * n3 * 0.5236
    volumeTexto := StrReplace(Format("{:.1f}", volume), ".", ",")

    novoTexto := medidaTexto ", com volume de " volumeTexto " " unidade "³"

    A_Clipboard := novoTexto          ; atribuição a A_Clipboard é síncrona
    Send("^v")
    Sleep(300)                        ; dá tempo do app processar o Ctrl+V
    A_Clipboard := original
}
