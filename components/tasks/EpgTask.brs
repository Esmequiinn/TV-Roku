sub init()
    m.top.functionName = "rodar"
end sub

sub rodar()
    p = m.top.pedido
    if type(p) <> "roAssociativeArray" then return
    urls = p.urls
    ids = p.ids
    nomes = p.nomes
    if type(urls) <> "roArray" or urls.Count() = 0
        m.top.erro = "Sin guía: agrega una en Ajustes"
        m.top.estado = "erro"
        return
    end if
    if type(ids) <> "roAssociativeArray" then ids = {}
    if type(nomes) <> "roAssociativeArray" then nomes = {}
    fs = CreateObject("roFileSystem")
    if not fs.Exists("cachefs:/tv/") then fs.CreateDirectory("cachefs:/tv/")
    velho = ""
    j = invalid
    if fs.Exists("cachefs:/tv/epg.json") then j = ParseJson(ReadAsciiFile("cachefs:/tv/epg.json"))
    if type(j) = "roAssociativeArray" then velho = Str_Of(j.dir)
    dir = "cachefs:/tv/epga/"
    if velho = dir then dir = "cachefs:/tv/epgb/"
    Ep_LimparDir(dir)
    if not fs.Exists(dir) then fs.CreateDirectory(dir)
    m.top.estado = "rede"
    agora = AgoraS()
    st = { ids: ids, nomes: nomes, quer: {}, alias: {}, mapaNome: {}, have: {}, fut: [], n: 0, de: agora - 4 * 3600, ate: agora + 30 * 3600, dir: dir, bufs: [], tams: [] }
    for i = 0 to 63
        st.bufs.Push([])
        st.tams.Push(0)
    end for
    algum = false
    ultimo = 0
    total = 0
    for each u in urls
        url = Tv_RawUrl(Str_Of(u))
        if url <> ""
            arq = "cachefs:/tv/epg_src.bin"
            DeleteFile(arq)
            code = Ep_Baixar(url, arq, 150, total)
            if code >= 200 and code < 300 and Ep_Gzip(arq)
                plano = "cachefs:/tv/epg_src.xml"
                DeleteFile(plano)
                code = Ep_Baixar("http://127.0.0.1:8888/gz?f=" + arq.EncodeUriComponent(), plano, 220, total)
                DeleteFile(arq)
                arq = plano
            end if
            if code >= 200 and code < 300
                algum = true
                Ep_Ler(arq, st)
                info = fs.Stat(arq)
                if info <> invalid and info.size <> invalid then total = total + info.size
            else
                ultimo = code
            end if
            DeleteFile(arq)
        end if
    end for
    for i = 0 to 63
        if st.bufs[i].Count() > 0 then Ep_Gravar(dir, i, st.bufs[i].Join(""))
    end for
    if not algum or st.n = 0
        Ep_LimparDir(dir)
        if algum
            m.top.erro = "La guía no coincide con tus canales"
        else if ultimo > 0
            m.top.erro = "HTTP " + ultimo.ToStr()
        else
            m.top.erro = "Sin conexión con la guía"
        end if
        m.top.estado = "erro"
        return
    end if
    futs = []
    for each f in st.fut
        futs.Push(f)
    end for
    WriteAsciiFile(dir + "fut.tsv", futs.Join(Chr(10)))
    res = { dir: dir, sig: Str_Of(p.sig), at: agora, have: st.have.Keys(), nomes: st.mapaNome, n: st.n }
    WriteAsciiFile("cachefs:/tv/epg.json", FormatJson(res))
    if velho <> "" and velho <> dir then Ep_LimparDir(velho)
    m.top.res = res
    m.top.estado = "ok"
end sub

function Ep_Baixar(url as string, arq as string, capMb as integer, antes as integer) as integer
    porta = CreateObject("roMessagePort")
    t = Tv_Transfer(url, porta, ["User-Agent: Mozilla/5.0 (Roku) TV/1.0"])
    if not t.AsyncGetToFile(arq) then return 0
    relogio = CreateObject("roTimespan")
    fs = CreateObject("roFileSystem")
    while relogio.TotalMilliseconds() < 600000
        msg = wait(1000, porta)
        if type(msg) = "roUrlEvent" then return msg.GetResponseCode()
        st = fs.Stat(arq)
        if st <> invalid and st.size <> invalid
            m.top.bytes = antes + st.size
            if st.size > capMb * 1048576
                t.AsyncCancel()
                return 200
            end if
        end if
    end while
    t.AsyncCancel()
    return 0
end function

function Ep_Gzip(arq as string) as boolean
    b = CreateObject("roByteArray")
    b.ReadFile(arq, 0, 2)
    return b.Count() >= 2 and b[0] = 31 and b[1] = 139
end function

sub Ep_LimparDir(dir as string)
    fs = CreateObject("roFileSystem")
    if not fs.Exists(dir) then return
    for each f in fs.GetDirectoryListing(dir)
        fs.Delete(dir + f)
    end for
end sub

function Ep_Shard(id as string) as integer
    h = 0
    for i = 1 to Len(id)
        h = (h * 31 + Asc(Mid(id, i, 1))) mod 65521
    end for
    return h mod 64
end function

sub Ep_Gravar(dir as string, sh as integer, texto as string)
    ba = CreateObject("roByteArray")
    ba.FromAsciiString(texto)
    arq = dir + "s" + sh.ToStr() + ".tsv"
    if CreateObject("roFileSystem").Exists(arq) then ba.AppendFile(arq) else ba.WriteFile(arq)
end sub

function Ep_Attr(s as string, nome as string) as string
    q = Chr(34)
    chave = " " + nome + "=" + q
    p = Instr(1, s, chave)
    if p = 0
        q = "'"
        chave = " " + nome + "='"
        p = Instr(1, s, chave)
        if p = 0 then return ""
    end if
    p = p + Len(chave)
    e = Instr(p, s, q)
    if e = 0 then return ""
    return Mid(s, p, e - p)
end function

function Ep_Unesc(s as string) as string
    if Instr(1, s, "&") = 0 then return s
    out = s.Replace("&lt;", "<").Replace("&gt;", ">").Replace("&quot;", Chr(34)).Replace("&apos;", "'").Replace("&#39;", "'").Replace("&#039;", "'")
    p = Instr(1, out, "&#")
    while p > 0
        e = Instr(p, out, ";")
        if e = 0 or e - p > 8 then exit while
        cod = Mid(out, p + 2, e - p - 2)
        n = 0
        if LCase(Left(cod, 1)) = "x" then n = Val(Mid(cod, 2), 16) else n = Val(cod)
        if n > 0 then out = Left(out, p - 1) + Chr(n) + Mid(out, e + 1) else exit while
        p = Instr(p, out, "&#")
    end while
    return out.Replace("&amp;", "&")
end function

function Ep_Tag(bloco as string, tag as string) as string
    p = Instr(1, bloco, "<" + tag)
    if p = 0 then return ""
    s = Instr(p, bloco, ">")
    if s = 0 then return ""
    if Mid(bloco, s - 1, 1) = "/" then return ""
    e = Instr(s, bloco, "</" + tag + ">")
    if e = 0 then return ""
    v = Mid(bloco, s + 1, e - s - 1).Trim()
    if Left(v, 9) = "<![CDATA[" then v = Mid(v, 10, Len(v) - 12)
    return Ep_Espacos(Ep_Unesc(v))
end function

function Ep_Cats(bloco as string) as string
    out = []
    p = Instr(1, bloco, "<category")
    while p > 0 and out.Count() < 6
        s = Instr(p, bloco, ">")
        e = Instr(p, bloco, "</category>")
        if s = 0 or e = 0 or e < s then exit while
        v = Ep_Espacos(Ep_Unesc(Mid(bloco, s + 1, e - s - 1)))
        if v <> "" then out.Push(v)
        p = Instr(e, bloco, "<category")
    end while
    return out.Join(" | ")
end function

function Ep_Espacos(s as string) as string
    if m.epReEsp = invalid then m.epReEsp = CreateObject("roRegex", "\s+", "")
    return m.epReEsp.ReplaceAll(s, " ").Trim()
end function

function Ep_Hora(v as string, dt as object) as integer
    t = v.Trim()
    if Len(t) < 14 then return 0
    dt.FromISO8601String(Mid(t, 1, 4) + "-" + Mid(t, 5, 2) + "-" + Mid(t, 7, 2) + "T" + Mid(t, 9, 2) + ":" + Mid(t, 11, 2) + ":" + Mid(t, 13, 2) + "Z")
    s = dt.AsSeconds()
    resto = Mid(t, 15).Trim()
    if Len(resto) >= 5
        sinal = Left(resto, 1)
        off = Mid(resto, 2, 2).ToInt() * 3600 + Mid(resto, 4, 2).ToInt() * 60
        if sinal = "+" then s = s - off
        if sinal = "-" then s = s + off
    end if
    return s
end function

sub Ep_Canal(bloco as string, st as object)
    abre = Left(bloco, Instr(1, bloco, ">"))
    idOrig = Ep_Unesc(Ep_Attr(abre, "id"))
    id = LCase(idOrig).Trim()
    if id = "" then return
    quer = st.ids.DoesExist(id)
    normQuer = ""
    primeiro = ""
    dn = Instr(1, bloco, "<display-name")
    while dn > 0
        ds = Instr(dn, bloco, ">")
        de = Instr(dn, bloco, "</display-name>")
        if ds = 0 or de = 0 then exit while
        nm = Tv_Norm(Ep_Unesc(Mid(bloco, ds + 1, de - ds - 1).Trim()))
        if primeiro = "" then primeiro = nm
        if normQuer = "" and nm <> "" and st.nomes.DoesExist(nm) then normQuer = nm
        dn = Instr(de, bloco, "<display-name")
    end while
    if normQuer <> ""
        quer = true
        if not st.mapaNome.DoesExist("n:" + normQuer) then st.mapaNome["n:" + normQuer] = id
    else if quer and primeiro <> ""
        if not st.mapaNome.DoesExist("n:" + primeiro) then st.mapaNome["n:" + primeiro] = id
    end if
    if quer then st.quer[id] = true
end sub

sub Ep_Programa(bloco as string, ch as string, ini as integer, fim as integer, st as object)
    titulo = Ep_Tag(bloco, "title")
    subt = Ep_Tag(bloco, "sub-title")
    desc = Ep_Tag(bloco, "desc")
    if Len(desc) > 420 then desc = Left(desc, 420) + "…"
    cat = Ep_Cats(bloco)
    icone = ""
    ip = Instr(1, bloco, "<icon")
    if ip > 0
        ie = Instr(ip, bloco, ">")
        if ie > 0 then icone = Ep_Unesc(Ep_Attr(Mid(bloco, ip, ie - ip + 1), "src"))
    end if
    fut = Tv_Futebol(titulo, cat, desc)
    f = "0"
    if fut then f = "1"
    linha = ch + Chr(9) + ini.ToStr() + Chr(9) + fim.ToStr() + Chr(9) + titulo.Replace(Chr(9), " ") + Chr(9) + subt.Replace(Chr(9), " ") + Chr(9) + desc.Replace(Chr(9), " ") + Chr(9) + cat.Replace(Chr(9), " ") + Chr(9) + icone + Chr(9) + f
    sh = Ep_Shard(ch)
    st.bufs[sh].Push(linha + Chr(10))
    st.tams[sh] = st.tams[sh] + Len(linha)
    if st.tams[sh] > 65536
        Ep_Gravar(st.dir, sh, st.bufs[sh].Join(""))
        st.bufs[sh] = []
        st.tams[sh] = 0
    end if
    if fut then st.fut.Push(ch + Chr(9) + ini.ToStr() + Chr(9) + fim.ToStr() + Chr(9) + titulo.Replace(Chr(9), " ") + Chr(9) + subt.Replace(Chr(9), " ") + Chr(9) + cat.Replace(Chr(9), " "))
    st.have[ch] = true
    st.n = st.n + 1
end sub

sub Ep_Ler(arq as string, st as object)
    fs = CreateObject("roFileSystem")
    info = fs.Stat(arq)
    if info = invalid or info.size = invalid then return
    tam = info.size
    ba = CreateObject("roByteArray")
    dt = CreateObject("roDateTime")
    cache = {}
    posi = 0
    resto = ""
    voltas = 0
    while posi < tam
        quer = 524288
        if posi + quer > tam then quer = tam - posi
        ba.ReadFile(arq, posi, quer)
        n = ba.Count()
        if n = 0 then exit while
        corte = n
        if posi + n < tam
            while corte > 0 and ba[corte - 1] <> 62
                corte = corte - 1
            end while
            if corte = 0 then corte = n
        end if
        if corte < n then ba.ReadFile(arq, posi, corte)
        s = resto + ba.ToAsciiString()
        posi = posi + corte
        sleep(5)
        p = 1
        resto = ""
        cst = Instr(1, s, "<channel ")
        while true
            voltas = voltas + 1
            Ceder(voltas, 300)
            if cst > 0 and cst < p then cst = Instr(p, s, "<channel ")
            pst = Instr(p, s, "<programme")
            if cst > 0 and (pst = 0 or cst < pst)
                cen = Instr(cst, s, "</channel>")
                if cen = 0
                    resto = Mid(s, cst)
                    exit while
                end if
                Ep_Canal(Mid(s, cst, cen - cst), st)
                cache = {}
                p = cen + 10
            else
                if pst = 0 then exit while
                gt = Instr(pst, s, ">")
                if gt = 0
                    resto = Mid(s, pst)
                    exit while
                end if
                attrs = Mid(s, pst, gt - pst + 1)
                bruto = Ep_Attr(attrs, "channel")
                if cache.DoesExist(bruto)
                    ch = cache[bruto]
                else
                    ch = LCase(Ep_Unesc(bruto)).Trim()
                    if not st.quer.DoesExist(ch)
                        if st.ids.DoesExist(ch) then st.quer[ch] = true else ch = ""
                    end if
                    cache[bruto] = ch
                end if
                fica = false
                ini = 0
                fim = 0
                if ch <> ""
                    ini = Ep_Hora(Ep_Attr(attrs, "start"), dt)
                    fim = Ep_Hora(Ep_Attr(attrs, "stop"), dt)
                    if fim <= ini then fim = ini + 1800
                    fica = ini > 0 and fim > st.de and ini < st.ate
                end if
                if fica
                    en = Instr(gt, s, "</programme>")
                    if en = 0
                        resto = Mid(s, pst)
                        exit while
                    end if
                    Ep_Programa(Mid(s, pst, en - pst), ch, ini, fim, st)
                    p = en + 12
                else
                    p = gt + 1
                end if
            end if
        end while
    end while
end sub
