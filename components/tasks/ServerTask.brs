sub init()
    m.top.functionName = "servir"
end sub

sub servir()
    porta = CreateObject("roMessagePort")
    ender = CreateObject("roSocketAddress")
    ender.SetPort(8888)
    ouvinte = CreateObject("roStreamSocket")
    ouvinte.SetMessagePort(porta)
    ouvinte.SetAddress(ender)
    ouvinte.NotifyReadable(true)
    if not ouvinte.Listen(8)
        m.top.status = "erro"
        return
    end if
    m.top.status = "pronto"
    clientes = {}
    pedaco = CreateObject("roByteArray")
    pedaco[8191] = 0
    relogio = CreateObject("roTimespan")
    while true
        msg = wait(250, porta)
        if type(msg) = "roSocketEvent"
            sid = msg.GetSocketID()
            if sid = ouvinte.GetID()
                if ouvinte.IsReadable()
                    con = ouvinte.Accept()
                    if con <> invalid
                        con.SetMessagePort(porta)
                        con.NotifyReadable(true)
                        clientes[Stri(con.GetID())] = { sock: con, dados: CreateObject("roByteArray"), nasceu: relogio.TotalMilliseconds(), respondido: false, fecharEm: 0 }
                    end if
                end if
            else
                k = Stri(sid)
                c = clientes[k]
                if c <> invalid
                    acabou = false
                    if c.sock.IsReadable()
                        n = c.sock.Receive(pedaco, 0, 8192)
                        if n > 0
                            if not c.respondido
                                for i = 0 to n - 1
                                    c.dados.Push(pedaco[i])
                                end for
                                req = Sv_Ler(c.dados.ToAsciiString(), c.dados.Count())
                                if req <> invalid
                                    try
                                        Sv_Rota(c.sock, req)
                                    catch e
                                        Sv_Enviar(c.sock, "500 Internal Server Error", "text/plain", "")
                                    end try
                                    c.respondido = true
                                    c.fecharEm = relogio.TotalMilliseconds() + 1500
                                end if
                            end if
                        else if n = 0
                            acabou = true
                        else if not c.sock.eAgain()
                            acabou = true
                        end if
                    end if
                    if acabou
                        c.sock.Close()
                        clientes.Delete(k)
                    end if
                end if
            end if
        end if
        agora = relogio.TotalMilliseconds()
        for each k in clientes.Keys()
            c = clientes[k]
            if (c.respondido and agora > c.fecharEm) or agora - c.nasceu > 120000
                c.sock.Close()
                clientes.Delete(k)
            end if
        end for
    end while
end sub

function Sv_Ler(buf as string, nbytes as integer) as dynamic
    crlf = Chr(13) + Chr(10)
    fimCab = Instr(1, buf, crlf + crlf)
    if fimCab = 0 then return invalid
    cab = Left(buf, fimCab - 1)
    linhas = cab.Split(crlf)
    primeira = linhas[0].Split(" ")
    if primeira.Count() < 2 then return { metodo: "GET", caminho: "/", consulta: "", corpo: "" }
    tam = 0
    for each l in linhas
        if LCase(Left(l, 15)) = "content-length:" then tam = Mid(l, 16).Trim().ToInt()
    end for
    corpo = Mid(buf, fimCab + 4)
    if nbytes - (fimCab + 3) < tam then return invalid
    caminho = primeira[1]
    consulta = ""
    q = Instr(1, caminho, "?")
    if q > 0
        consulta = Mid(caminho, q + 1)
        caminho = Left(caminho, q - 1)
    end if
    return { metodo: UCase(primeira[0]), caminho: caminho, consulta: consulta, corpo: corpo }
end function

function Sv_Param(consulta as string, nome as string) as string
    for each parte in consulta.Split("&")
        c = Instr(1, parte, "=")
        if c > 1 and Left(parte, c - 1) = nome then return CreateObject("roUrlTransfer").Unescape(Mid(parte, c + 1).Replace("+", " "))
    end for
    return ""
end function

sub Sv_Rota(sock as object, req as object)
    if req.metodo = "GET" and Left(req.caminho, 6) = "/hlsp/"
        Sv_Hlsp(sock, Mid(req.caminho, 7), Sv_Param(req.consulta, "u"))
        return
    end if
    if req.metodo = "GET" and req.caminho = "/gz"
        Sv_Gz(sock, Sv_Param(req.consulta, "f"))
        return
    end if
    if req.metodo = "POST" and req.caminho = "/texto"
        campo = m.top.campo
        if type(campo) = "roAssociativeArray" and Str_Of(campo.id) <> ""
            m.top.texto = { id: Str_Of(campo.id), valor: req.corpo }
            Sv_Enviar(sock, "200 OK", "application/json", FormatJson({ ok: true }))
        else
            Sv_Enviar(sock, "200 OK", "application/json", FormatJson({ ok: false }))
        end if
        return
    end if
    if req.metodo = "GET" and req.caminho = "/estado"
        campo = m.top.campo
        if type(campo) <> "roAssociativeArray" then campo = {}
        Sv_Enviar(sock, "200 OK", "application/json; charset=utf-8", FormatJson({ id: Str_Of(campo.id), titulo: Str_Of(campo.titulo), valor: Str_Of(campo.valor) }))
        return
    end if
    if req.metodo = "GET" and (req.caminho = "/" or req.caminho = "/index.html")
        Sv_Enviar(sock, "200 OK", "text/html; charset=utf-8", Sv_Pagina())
        return
    end if
    Sv_Enviar(sock, "404 Not Found", "text/plain", "")
end sub

function Sv_Pagina() as string
    t = m.top.textos
    if type(t) <> "roAssociativeArray" then t = {}
    html = ReadAsciiFile("pkg:/web/index.html")
    for each k in t
        html = html.Replace("{{" + k + "}}", Str_Of(t[k]))
    end for
    return html
end function

sub Sv_Enviar(sock as object, status as string, tipo as string, corpo as string)
    crlf = Chr(13) + Chr(10)
    dados = CreateObject("roByteArray")
    dados.FromAsciiString(corpo)
    cab = "HTTP/1.1 " + status + crlf + "Content-Type: " + tipo + crlf + "Content-Length: " + dados.Count().ToStr() + crlf + "Cache-Control: no-store" + crlf + "Connection: close" + crlf + crlf
    b = CreateObject("roByteArray")
    b.FromAsciiString(cab)
    Sv_Escrever(sock, b, 400)
    if dados.Count() > 0 then Sv_Escrever(sock, dados, 400)
end sub

sub Sv_Escrever(sock as object, dados as object, paciencia as integer)
    total = dados.Count()
    enviado = 0
    ocioso = 0
    while enviado < total and ocioso < paciencia
        n = sock.Send(dados, enviado, total - enviado)
        if n > 0
            enviado = enviado + n
            ocioso = 0
        else
            ocioso = ocioso + 1
            sleep(10)
        end if
    end while
end sub

sub Sv_Gz(sock as object, arq as string)
    fs = CreateObject("roFileSystem")
    if Left(arq, 12) <> "cachefs:/tv/" or Instr(1, arq, "..") > 0 or not fs.Exists(arq)
        Sv_Enviar(sock, "404 Not Found", "text/plain", "")
        return
    end if
    info = fs.Stat(arq)
    tam = 0
    if info <> invalid and info.size <> invalid then tam = info.size
    crlf = Chr(13) + Chr(10)
    cab = "HTTP/1.1 200 OK" + crlf + "Content-Type: application/xml" + crlf + "Content-Encoding: gzip" + crlf + "Content-Length: " + tam.ToStr() + crlf + "Cache-Control: no-store" + crlf + "Connection: close" + crlf + crlf
    b = CreateObject("roByteArray")
    b.FromAsciiString(cab)
    Sv_Escrever(sock, b, 400)
    posi = 0
    ba = CreateObject("roByteArray")
    while posi < tam
        quer = 262144
        if posi + quer > tam then quer = tam - posi
        ba.ReadFile(arq, posi, quer)
        if ba.Count() = 0 then exit while
        Sv_Escrever(sock, ba, 3000)
        posi = posi + ba.Count()
    end while
end sub

sub Sv_Hlsp(sock as object, tipo as string, url as string)
    if url = ""
        Sv_Enviar(sock, "404 Not Found", "text/plain", "")
        return
    end if
    info = m.top.hlsp
    cab = []
    if type(info) = "roAssociativeArray" and type(info.headers) = "roArray" then cab = info.headers
    if tipo = "p"
        r = Hlsp_Text(url, cab, 15000)
        if r.code < 200 or r.code >= 400
            Sv_Enviar(sock, "502 Bad Gateway", "text/plain", "")
            return
        end if
        Sv_Enviar(sock, "200 OK", "application/vnd.apple.mpegurl", Hlsp_Rewrite(r.text, url))
        return
    end if
    r = Hlsp_File(url, cab, "", 60000)
    if r.file = "" or r.code < 200 or r.code >= 400
        if r.file <> "" then DeleteFile(r.file)
        Sv_Enviar(sock, "502 Bad Gateway", "text/plain", "")
        return
    end if
    fs = CreateObject("roFileSystem")
    st = fs.Stat(r.file)
    tam = 0
    if type(st) = "roAssociativeArray" and st.size <> invalid then tam = st.size
    ini = 0
    tipoC = "application/octet-stream"
    if r.type <> "" then tipoC = r.type
    if tipo = "s"
        cabeca = CreateObject("roByteArray")
        cabeca.ReadFile(r.file, 0, 4096)
        at = Hlsp_Sync(cabeca)
        if at > 0 then ini = at
        tipoC = "video/mp2t"
    end if
    corpo = CreateObject("roByteArray")
    if tam > ini then corpo.ReadFile(r.file, ini, tam - ini)
    DeleteFile(r.file)
    crlf = Chr(13) + Chr(10)
    txt = "HTTP/1.1 200 OK" + crlf + "Content-Type: " + tipoC + crlf + "Content-Length: " + corpo.Count().ToStr() + crlf + "Cache-Control: no-store" + crlf + "Connection: close" + crlf + crlf
    b = CreateObject("roByteArray")
    b.FromAsciiString(txt)
    Sv_Escrever(sock, b, 400)
    if corpo.Count() > 0 then Sv_Escrever(sock, corpo, 3000)
end sub
