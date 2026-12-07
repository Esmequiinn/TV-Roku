sub init()
    m.top.functionName = "rodar"
end sub

function Lt_Versao() as string
    return "tv1"
end function

sub rodar()
    p = m.top.pedido
    if type(p) <> "roAssociativeArray" then return
    url = Tv_RawUrl(Str_Of(p.url))
    rede = Bool_Of(p.rede, false)
    fs = CreateObject("roFileSystem")
    if not fs.Exists("cachefs:/tv/") then fs.CreateDirectory("cachefs:/tv/")
    meta = invalid
    if fs.Exists("cachefs:/tv/lista.json") then meta = ParseJson(ReadAsciiFile("cachefs:/tv/lista.json"))
    valido = type(meta) = "roAssociativeArray" and Str_Of(meta.url) = url and Str_Of(meta.v) = Lt_Versao()
    if not valido then rede = true
    if valido and not rede
        m.top.estado = "local"
        pacote = ReadAsciiFile("cachefs:/tv/lista.txt")
        if pacote <> ""
            Lt_Publicar(pacote, Str_Of(meta.grupos), Str_Of(meta.epg), ToInt(meta.n, 0), ToInt(meta.at, 0))
            if Abs(AgoraS() - ToInt(meta.at, 0)) > 12 * 3600 then rede = true
        else
            rede = true
        end if
    end if
    if not rede
        m.top.estado = "ok"
        return
    end if
    if url = ""
        m.top.estado = "ok"
        return
    end if
    m.top.estado = "rede"
    tmp = "cachefs:/tv/lista.m3u"
    DeleteFile(tmp)
    code = Lt_Baixar(url, tmp)
    if code < 200 or code >= 300
        DeleteFile(tmp)
        if code > 0 then m.top.erro = "HTTP " + code.ToStr() else m.top.erro = "Sin conexión con la lista"
        m.top.estado = "erro"
        return
    end if
    cabeca = CreateObject("roByteArray")
    cabeca.ReadFile(tmp, 0, 512)
    txt = cabeca.ToAsciiString()
    if Instr(1, txt, "#EXTM3U") = 0 and Instr(1, txt, "#EXTINF") = 0
        DeleteFile(tmp)
        m.top.erro = "La dirección no es una lista M3U"
        m.top.estado = "erro"
        return
    end if
    r = Lt_Ler(tmp)
    DeleteFile(tmp)
    if r.n = 0
        m.top.erro = "La lista no tiene canales en vivo"
        m.top.estado = "erro"
        return
    end if
    at = AgoraS()
    WriteAsciiFile("cachefs:/tv/lista.txt", r.pacote)
    WriteAsciiFile("cachefs:/tv/lista.json", FormatJson({ url: url, v: Lt_Versao(), at: at, n: r.n, grupos: r.grupos, epg: r.epg }))
    Lt_Publicar(r.pacote, r.grupos, r.epg, r.n, at)
    m.top.estado = "ok"
end sub

sub Lt_Publicar(pacote as string, grupos as string, epg as string, n as integer, at as integer)
    m.top.res = { pacote: pacote, grupos: grupos, epg: epg, n: n, at: at }
end sub

function Lt_Baixar(url as string, arq as string) as integer
    porta = CreateObject("roMessagePort")
    t = Tv_Transfer(url, porta, ["User-Agent: Mozilla/5.0 (Roku) TV/1.0"])
    if not t.AsyncGetToFile(arq) then return 0
    relogio = CreateObject("roTimespan")
    fs = CreateObject("roFileSystem")
    while relogio.TotalMilliseconds() < 120000
        msg = wait(700, porta)
        if type(msg) = "roUrlEvent" then return msg.GetResponseCode()
        st = fs.Stat(arq)
        if st <> invalid and st.size <> invalid then m.top.bytes = st.size
    end while
    t.AsyncCancel()
    return 0
end function

function Lt_Attr(linha as string, nome as string) as string
    if m.ltRe = invalid then m.ltRe = {}
    re = m.ltRe[nome]
    if re = invalid
        re = CreateObject("roRegex", "(?:^|[\s,:])" + nome + "=(?:" + Chr(34) + "([^" + Chr(34) + "]*)" + Chr(34) + "|'([^']*)'|([^\s,]*))", "")
        m.ltRe[nome] = re
    end if
    mt = re.Match(linha)
    if mt.Count() < 2 then return ""
    for i = 1 to mt.Count() - 1
        if mt[i] <> invalid and mt[i] <> "" then return mt[i].Trim()
    end for
    return ""
end function

function Lt_Vod(url as string) as boolean
    low = LCase(url)
    if Instr(1, low, "/movie/") > 0 or Instr(1, low, "/series/") > 0 then return true
    for each corte in ["?", "#", "|"]
        q = Instr(1, low, corte)
        if q > 0 then low = Left(low, q - 1)
    end for
    for each ext in [".mp4", ".mkv", ".avi", ".mov", ".wmv", ".m4v", ".mp3", ".flac"]
        if Right(low, Len(ext)) = ext then return true
    end for
    return false
end function

sub Lt_Epg(st as object, v as string)
    for each p in v.Replace(",", " ").Split(" ")
        u = p.Trim()
        if u <> "" and not st.epgVisto.DoesExist(u)
            st.epgVisto[u] = true
            st.epg.Push(u)
        end if
    end for
end sub

function Lt_Grupo(st as object, g as string) as integer
    if st.gIdx.DoesExist(g) then return st.gIdx[g]
    i = st.grupos.Count()
    st.grupos.Push(g)
    st.gIdx[g] = i
    return i
end function

sub Lt_Entrada(st as object, url as string)
    if not st.temExt then return
    st.temExt = false
    if Lt_Vod(url) then return
    ext = st.ext
    pedacos = ext.Split(Chr(34))
    ultimo = pedacos[pedacos.Count() - 1]
    v = Instr(1, ultimo, ",")
    nome = ""
    if v > 0 then nome = Mid(ultimo, v + 1).Trim()
    tvgid = LCase(Lt_Attr(ext, "tvg-id")).Trim()
    tvgnome = Lt_Attr(ext, "tvg-name")
    logo = Lt_Attr(ext, "tvg-logo")
    if logo = "" then logo = Lt_Attr(ext, "logo")
    grupo = Lt_Attr(ext, "group-title")
    if grupo = "" then grupo = st.grp
    if nome = "" then nome = tvgnome
    if nome = "" then nome = "Canal"
    ua = st.ua
    ref = st.ref
    barra = Instr(1, url, "|")
    limpa = url
    if barra > 0
        limpa = Left(url, barra - 1)
        for each par in Mid(url, barra + 1).Split("&")
            e = Instr(1, par, "=")
            if e > 1
                k = LCase(Left(par, e - 1))
                if k = "user-agent" then ua = Mid(par, e + 1)
                if k = "referer" or k = "referrer" then ref = Mid(par, e + 1)
            end if
        end for
    end if
    cab = []
    if ua <> "" then cab.Push("User-Agent: " + ua)
    if ref <> "" then cab.Push("Referer: " + ref)
    norm = Tv_Norm(nome)
    chave = tvgid
    if chave = ""
        if norm <> "" then chave = "n:" + norm else chave = "n:" + nome
    end if
    c = -1
    if tvgid <> "" and st.idx.DoesExist(chave) then c = st.idx[chave]
    if c < 0
        if tvgid = "" and st.idx.DoesExist(chave) then chave = chave + "#" + st.canais.Count().ToStr()
        c = st.canais.Count()
        st.canais.Push({ k: chave, n: nome, l: logo, g: Lt_Grupo(st, grupo), t: tvgid, nn: norm, o: [] })
        st.idx[chave] = c
    else if st.canais[c].l = "" and logo <> ""
        st.canais[c].l = logo
    end if
    st.canais[c].o.Push(limpa + Chr(2) + cab.Join(Chr(3)))
end sub

sub Lt_Linha(st as object, bruta as string)
    l = bruta.Trim()
    if l = "" then return
    if Left(l, 1) = Chr(65279) then l = Mid(l, 2)
    if Left(l, 7) = "#EXTM3U"
        for each a in ["url-tvg", "x-tvg-url", "tvg-url"]
            v = Lt_Attr(l, a)
            if v <> "" then Lt_Epg(st, v)
        end for
    else if Left(l, 7) = "#EXTINF"
        st.ext = l
        st.temExt = true
        st.ua = ""
        st.ref = ""
        st.grp = ""
    else if UCase(Left(l, 11)) = "#EXTVLCOPT:"
        o = Mid(l, 12)
        lo = LCase(o)
        if Left(lo, 16) = "http-user-agent=" then st.ua = Mid(o, 17)
        if Left(lo, 14) = "http-referrer=" then st.ref = Mid(o, 15)
        if Left(lo, 13) = "http-referer=" then st.ref = Mid(o, 14)
    else if UCase(Left(l, 8)) = "#EXTGRP:"
        st.grp = Mid(l, 9).Trim()
    else if Left(l, 1) = "#"
    else
        Lt_Entrada(st, l)
    end if
end sub

function Lt_Ler(arq as string) as object
    st = { canais: [], idx: {}, grupos: [], gIdx: {}, epg: [], epgVisto: {}, ext: "", temExt: false, ua: "", ref: "", grp: "" }
    fs = CreateObject("roFileSystem")
    info = fs.Stat(arq)
    tam = 0
    if info <> invalid and info.size <> invalid then tam = info.size
    ba = CreateObject("roByteArray")
    posi = 0
    i = 0
    while posi < tam and st.canais.Count() < 20000
        quer = 262144
        if posi + quer > tam then quer = tam - posi
        ba.ReadFile(arq, posi, quer)
        n = ba.Count()
        if n = 0 then exit while
        corte = n
        if posi + n < tam
            while corte > 0 and ba[corte - 1] <> 10
                corte = corte - 1
            end while
            if corte = 0 then corte = n
        end if
        if corte < n then ba.ReadFile(arq, posi, corte)
        posi = posi + corte
        for each ln in ba.ToAsciiString().Replace(Chr(13), Chr(10)).Split(Chr(10))
            i = i + 1
            Ceder(i, 300)
            Lt_Linha(st, ln)
        end for
    end while
    linhas = []
    j = 0
    for each k in st.canais
        j = j + 1
        Ceder(j, 200)
        ops = []
        for each id in Stp_Ids(k.nn)
            ops.Push(id + Chr(2))
        end for
        ops.Append(k.o)
        linhas.Push(Lt_Limpo(k.k) + Chr(9) + Lt_Limpo(k.n) + Chr(9) + Lt_Limpo(k.l) + Chr(9) + k.g.ToStr() + Chr(9) + Lt_Limpo(k.t) + Chr(9) + k.nn + Chr(9) + Lt_Limpo(ops.Join(Chr(1))))
    end for
    gs = []
    for each g in st.grupos
        gs.Push(Lt_Limpo(g))
    end for
    return { n: st.canais.Count(), pacote: linhas.Join(Chr(10)), grupos: gs.Join(Chr(10)), epg: st.epg.Join(Chr(10)) }
end function

function Lt_Limpo(s as string) as string
    if Instr(1, s, Chr(9)) = 0 and Instr(1, s, Chr(10)) = 0 then return s
    return s.Replace(Chr(9), " ").Replace(Chr(10), " ")
end function
