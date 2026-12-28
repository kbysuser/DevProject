
Function teikeibun(template As String, ParamArray args2() ) As String
    dim k  as long : k=1 
    dim ret as string : ret=template
    dim a as variant : cell as range

    for each a in args2
        if not isObject(a) then
            ret = replace(ret,"${"&k&"}",Cstr(a))
            k=k+1
        elseif TypeOf a Is Range then
            for each  cell in a
                ret = replace(ret,"${"&k&"}",Cstr(cell.text))
                k=k+1
            next cell
        End if
    Next a

    teikeibun = ret
End function