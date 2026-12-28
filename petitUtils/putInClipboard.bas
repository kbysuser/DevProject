
Attribute VB_NAME = "Module_putInClipboard"
Sub putInClipboard()
    Attribute putInClipboard.VB_ProcData.VB_Invoke_Func="C\n14"
    dim str: str=""
    for each cell in selection
        str = str & cell.value
    Next

    with CreateObject("Forms.Textbox.1")
        .MultiLine=true
        .text=str
        .selstart=0
        .SelLength=.TextLength
        .Copy
    end with
    msgbox "以下の文字列をコピーしました。(長いと見切れます)" & vbCrLf & vbCrLf & str

end sub