function Pl_Ms() as integer
    return m.relogio.TotalMilliseconds()
end function

sub Pl_Iniciar()
    m.canal = -1
    m.opcao = 0
    m.tentativa = 0
    m.opcoesTentadas = 0
    m.religou = 0
    m.reintentoStp = 0
    m.semSinal = false
    m.modoVideo = "nada"
    m.tocouEm = 0
    m.prontoEm = 0
    m.abrirEm = 0
    m.adiarAbertura = false
    m.stpPend = ""
    m.stpDesde = 0
    m.stpCache = {}
    m.viaBoa = {}
    m.bufDesde = 0
    m.ultPos = -1
    m.parado = 0
    m.barraAte = 0
    m.barraOffset = 0
    m.barraInfo = false
    m.okEm = 0
    m.listaAberta = false
    m.listaSel = 0
    m.listaTopo = 0
    m.listaMexeuEm = 0
    m.marcadoChave = ""
    m.marcadoTitulo = ""
    m.video.observeField("state", "onVideoEstado")
end sub

sub Pl_Construir()
    g = m.gPlayer
    m.plSpin = Ui_Spinner(g, 960, 540, 36)
    m.plSemTit = Ui_Txt(g, "headline", 0, 470, 1920, "0xFFFFFFFF", "center")
    m.plSemSub = Ui_Txt(g, "plrcorpo", 0, 530, 1920, Hx("A9B4C8"), "center")
    b = g.createChild("Group")
    m.bar = b
    Ui_Veu(b, 0, 520, 1920, 560, 0.92)
    m.barDesc = b.createChild("Group")
    Ui_Caixa(m.barDesc, 60, 580, 1800, 160, 13, Hx("1E222C"), 0.85)
    m.barDescSub = Ui_Txt(m.barDesc, "cwtitulo", 100, 600, 1720, "0xFFFFFFFF")
    m.barDescTxt = Ui_Bloco(m.barDesc, "detsin", 100, 640, 1720, 3, 36, Hx("DCE0EA"))
    Ui_Caixa(b, 60, 752, 1800, 284, 17, Hx("1E222C"), 0.9)
    Ui_Caixa(b, 100, 786, 200, 112, 11, Hx("2C3140"))
    m.barLogo = Ui_Logo(b, 114, 796, 172, 92)
    m.barNum = Ui_Txt(b, "headline", 104, 918, 190, "0xFFFFFFFF")
    m.barNome = Ui_Txt(b, "row", 328, 780, 1050, Hx("C9C9D6"))
    m.barHora = Ui_Txt(b, "row", 1420, 780, 400, Hx("C9C9D6"), "right")
    m.barBadgeCx = Ui_Caixa(b, 328, 824, 124, 36, 7, Hx("E5484D"))
    m.barBadge = Ui_Txt(b, "g23b", 328, 824, 124, "0xFFFFFFFF", "center")
    m.barBadge.height = 36
    m.barBadge.vertAlign = "center"
    m.barInfo = Ui_Txt(b, "g23b", 470, 824, 1300, Hx("A9A9B8"))
    m.barInfo.height = 36
    m.barInfo.vertAlign = "center"
    m.barTit = Ui_Txt(b, "titulo3", 328, 866, 1250, "0xFFFFFFFF")
    m.barSino = Ui_Icone(b, "bell", 0, 878, 34, Hx("7CC4FF"))
    m.barProx = Ui_Txt(b, "plrcorpo", 328, 928, 1350, Hx("A9A9B8"))
    m.barIni = Ui_Txt(b, "callout", 0, 970, 300, Hx("C9C9D6"), "right")
    m.barFim = Ui_Txt(b, "callout", 1696, 970, 200, Hx("C9C9D6"))
    m.barTrilho = Ui_Caixa(b, 328, 984, 1350, 6, 3, Hx("5A5A66"), 0.8)
    m.barCheio = Ui_Caixa(b, 328, 984, 1350, 6, 3, "0xFFFFFFFF")
    b.visible = false
    l = g.createChild("Group")
    m.lst = l
    Ui_Veu(l, 0, 0, 980, 1080, 0.96, true)
    Ui_Rect(l, 0, 0, 720, 1080, Hx("070C18"), 0.9)
    t = Ui_Txt(l, "g22m", 60, 50, 400, Hx("6B7790"))
    m.lstTitulo = t
    m.lstSetaE = Ui_Txt(l, "headline", 60, 82, 40, Hx("A9B4C8"))
    m.lstSetaE.text = "◀"
    m.lstGrupo = Ui_Txt(l, "headline", 104, 82, 500, "0xFFFFFFFF")
    m.lstSetaD = Ui_Txt(l, "headline", 0, 82, 40, Hx("A9B4C8"))
    m.lstSetaD.text = "▶"
    m.lstConta = Ui_Txt(l, "g22m", 480, 96, 200, Hx("6B7790"), "right")
    m.lstVazio = Ui_Bloco(l, "body", 60, 170, 600, 3, 34, Hx("A9B4C8"))
    m.lstLinhas = []
    for i = 0 to 7
        y = 150 + i * 100
        rg = l.createChild("Group")
        rg.translation = [40, y]
        row = { g: rg }
        row.cx = Ui_Caixa(rg, 0, 0, 640, 92, 13, "0xFFFFFFFF")
        row.num = Ui_Txt(rg, "g22m", 18, 0, 64, Hx("6B7790"))
        row.num.height = 92
        row.num.vertAlign = "center"
        row.logo = Ui_Logo(rg, 84, 14, 104, 64)
        row.estrela = Ui_Txt(rg, "body", 206, 14, 30, Hx("F5C542"))
        row.estrela.text = "★"
        row.nome = Ui_Txt(rg, "body", 206, 14, 420, "0xFFFFFFFF")
        row.prog = Ui_Txt(rg, "caption2", 206, 50, 420, Hx("A9B4C8"))
        row.trilho = Ui_Caixa(rg, 206, 82, 404, 4, 2, "0xFFFFFFFF", 0.12)
        row.cheio = Ui_Caixa(rg, 206, 82, 404, 4, 2, Hx("7CC4FF"))
        row.marca = Ui_Caixa(rg, -14, 20, 6, 52, 3, Hx("7CC4FF"))
        m.lstLinhas.Push(row)
    end for
    m.lstTeclas = l.createChild("Group")
    l.visible = false
end sub

function Pl_NOps(c as integer) as integer
    if c < 0 or c >= m.canais.Count() then return 0
    return m.canais[c].ops.Count()
end function

function Pl_Op() as dynamic
    if m.canal < 0 or m.canal >= m.canais.Count() then return invalid
    ops = m.canais[m.canal].ops
    if m.opcao < 0 or m.opcao >= ops.Count() then return invalid
    return ops[m.opcao]
end function

function Pl_EhStp() as boolean
    o = Pl_Op()
    if o = invalid then return false
    return Stp_Es(o.u)
end function

sub Pl_Janela()
    if m.modoVideo = "cheio"
        m.video.translation = [0, 0]
        m.video.width = 1920
        m.video.height = 1080
    else if m.modoVideo = "previa"
        m.video.translation = [80, 56]
        m.video.width = 768
        m.video.height = 432
    end if
end sub

function Pl_Formato(url as string) as string
    low = LCase(url)
    q = Instr(1, low, "?")
    caminho = low
    if q > 0 then caminho = Left(low, q - 1)
    if Right(caminho, 4) = ".mp4" or Right(caminho, 4) = ".m4v" then return "mp4"
    if Right(caminho, 4) = ".mkv" then return "mkv"
    if Right(caminho, 4) = ".mpd" then return "dash"
    if Right(caminho, 3) = ".ts" then return ""
    return "hls"
end function

function Pl_Ts(url as string) as string
    low = LCase(url)
    q = Instr(1, low, "?")
    caminho = low
    if q > 0 then caminho = Left(low, q - 1)
    if Right(caminho, 3) = ".ts" then return Left(url, Len(caminho) - 3) + ".m3u8" + Mid(url, Len(caminho) + 1)
    return ""
end function

function Pl_Tentativas(url as string) as object
    out = []
    ts = Pl_Ts(url)
    if ts <> ""
        out.Push({ u: ts, px: false })
        out.Push({ u: url, px: false })
        return out
    end if
    hls = Pl_Formato(url) = "hls"
    direto = { u: url, px: false }
    proxy = { u: url, px: true }
    if hls and m.server <> invalid and m.server.status = "pronto"
        if m.viaBoa[url] = true
            out.Push(proxy)
            out.Push(direto)
        else
            out.Push(direto)
            out.Push(proxy)
        end if
    else
        out.Push(direto)
    end if
    return out
end function

sub Pl_IniciarOpcao()
    m.abrirEm = 0
    m.stpPend = ""
    o = Pl_Op()
    if o = invalid
        if m.canal >= 0 and Pl_NOps(m.canal) > 0
            m.opcao = 0
            o = Pl_Op()
        end if
        if o = invalid then return
    end if
    url = o.u
    cab = o.h
    if Stp_Es(url)
        ca = m.stpCache[url]
        if ca = invalid or AgoraS() - ca.at > 4 * 3600
            m.stpPend = url
            m.stpDesde = Pl_Ms()
            m.video.control = "stop"
            m.semSinal = false
            m.tocouEm = Pl_Ms()
            m.prontoEm = 0
            m.stpTask = CreateObject("roSGNode", "StpTask")
            m.stpTask.observeField("res", "onStp")
            m.stpTask.tok = url
            m.stpTask.control = "RUN"
            return
        end if
        cab = Stp_Cab(url, ca.ref)
        url = ca.url
    end if
    ts = Pl_Tentativas(url)
    if m.tentativa >= ts.Count() then m.tentativa = ts.Count() - 1
    t = ts[m.tentativa]
    m.viaProxy = t.px
    m.urlAtual = url
    alvo = t.u
    if t.px
        m.server.hlsp = { headers: cab }
        alvo = "http://127.0.0.1:8888/hlsp/p?u=" + CreateObject("roUrlTransfer").Escape(t.u)
    end if
    ct = CreateObject("roSGNode", "ContentNode")
    ct.url = alvo
    ct.live = true
    f = Pl_Formato(t.u)
    if t.px then f = "hls"
    if f <> "" then ct.streamFormat = f
    hs = []
    temUa = false
    for each h in cab
        hs.Push(h)
        if LCase(Left(h, 11)) = "user-agent:" then temUa = true
    end for
    if not temUa then hs.Push("User-Agent: VLC/3.0.20 LibVLC/3.0.20")
    ct.HttpHeaders = hs
    m.video.control = "stop"
    Pl_Janela()
    m.video.content = ct
    m.video.control = "play"
    m.video.visible = true
    m.tocouEm = Pl_Ms()
    m.prontoEm = 0
    m.bufDesde = 0
    m.ultPos = -1
    m.parado = 0
end sub

sub onStp()
    r = m.stpTask.res
    if type(r) <> "roAssociativeArray" or Str_Of(r.tok) <> m.stpPend then return
    m.stpPend = ""
    if r.ok
        m.stpCache[r.tok] = { url: r.url, ref: Str_Of(r.ref), at: AgoraS() }
        Pl_IniciarOpcao()
    else
        Pl_ProximaTentativa()
    end if
    App_Pintar()
end sub

sub Pl_Tocar(c as integer, op as integer, modo as string)
    if c < 0 or c >= m.canais.Count() then return
    if c = m.canal and m.modoVideo <> "nada" and not m.semSinal and op = m.opcao
        m.modoVideo = modo
        Pl_Janela()
        return
    end if
    if modo = "cheio" and m.canal >= 0 and m.canal <> c and m.canal < m.canais.Count() then m.cfg.anterior = m.canais[m.canal].k
    m.canal = c
    m.opcao = op
    m.modoVideo = modo
    m.tentativa = 0
    m.opcoesTentadas = 0
    m.religou = 0
    m.reintentoStp = 0
    m.semSinal = false
    if m.cfg.ultimo <> m.canais[c].k
        m.cfg.ultimo = m.canais[c].k
        Cfg_Salvar()
    end if
    if m.adiarAbertura
        m.video.control = "stop"
        m.abrirEm = Pl_Ms() + 650
        m.tocouEm = Pl_Ms()
        m.prontoEm = 0
        m.stpPend = ""
        return
    end if
    Pl_IniciarOpcao()
end sub

sub Pl_Parar()
    m.abrirEm = 0
    m.stpPend = ""
    if m.modoVideo <> "nada" then m.video.control = "stop"
    m.video.visible = false
    m.modoVideo = "nada"
    m.prontoEm = 0
end sub

sub Pl_Ir(c as integer, op as integer)
    m.tela = "player"
    m.listaAberta = false
    m.barraOffset = 0
    m.barraInfo = false
    m.barraAte = Pl_Ms() + 4500
    Pl_Tocar(c, op, "cheio")
    App_Pintar()
end sub

sub Pl_MudarOpcao(d as integer)
    n = Pl_NOps(m.canal)
    if m.canal < 0 or n < 1 then return
    if n = 1
        Toast(Lg("Este canal solo tiene una opción"))
        return
    end if
    m.opcao = ((m.opcao + d) mod n + n) mod n
    m.tentativa = 0
    m.opcoesTentadas = 0
    m.religou = 0
    m.reintentoStp = 0
    m.semSinal = false
    if m.modoVideo = "nada" then m.modoVideo = "cheio"
    Pl_IniciarOpcao()
    Toast(Tf("Opción {n} de {t}", { n: m.opcao + 1, t: n }))
end sub

sub Pl_ProximaTentativa()
    n = Pl_NOps(m.canal)
    if n = 0 then return
    o = Pl_Op()
    stp = Pl_EhStp()
    tgh = stp and Left(o.u, 4) = "tgh:"
    ntent = 1
    if not stp and o <> invalid then ntent = Pl_Tentativas(o.u).Count()
    if stp
        ca = m.stpCache[o.u]
        if ca <> invalid then ntent = Pl_Tentativas(ca.url).Count()
    end if
    if m.prontoEm = 0 and m.tentativa + 1 < ntent
        m.tentativa = m.tentativa + 1
        Pl_IniciarOpcao()
        return
    end if
    if stp and m.prontoEm = 0
        m.stpCache.Delete(o.u)
        if not tgh and m.reintentoStp < 1
            m.reintentoStp = m.reintentoStp + 1
            m.tentativa = 0
            Pl_IniciarOpcao()
            return
        end if
    end if
    if m.prontoEm > 0 and m.religou < 2
        m.religou = m.religou + 1
        Pl_IniciarOpcao()
        return
    end if
    m.opcoesTentadas = m.opcoesTentadas + 1
    if m.opcoesTentadas >= n
        m.semSinal = true
        m.video.control = "stop"
        App_Pintar()
        return
    end if
    m.opcao = (m.opcao + 1) mod n
    m.tentativa = 0
    m.religou = 0
    m.reintentoStp = 0
    Pl_IniciarOpcao()
    if m.modoVideo = "cheio" then Toast(Tf("Probando opción {n} de {t}", { n: m.opcao + 1, t: n }))
end sub

sub onVideoEstado()
    st = m.video.state
    if m.canal < 0 or m.modoVideo = "nada" or m.semSinal then return
    if st = "playing"
        if m.prontoEm = 0
            m.prontoEm = Pl_Ms()
            if m.urlAtual <> invalid then m.viaBoa[m.urlAtual] = m.viaProxy
            App_Pintar()
        end if
        m.bufDesde = 0
    else if st = "buffering"
        if m.bufDesde = 0 then m.bufDesde = Pl_Ms()
    else if st = "error" or st = "finished"
        if m.stpPend = "" and m.abrirEm = 0 then Pl_ProximaTentativa()
    end if
end sub

sub Pl_Vigiar()
    agora = Pl_Ms()
    if m.stpPend <> ""
        if agora - m.stpDesde > 30000
            m.stpPend = ""
            Pl_ProximaTentativa()
        end if
        return
    end if
    if m.canal < 0 or m.modoVideo = "nada" or m.semSinal then return
    if m.abrirEm > 0
        if agora >= m.abrirEm then Pl_IniciarOpcao()
        return
    end if
    if m.prontoEm > 0 and agora - m.prontoEm > 30000 then m.religou = 0
    falhou = false
    st = m.video.state
    if m.prontoEm = 0 and agora - m.tocouEm > 16000 then falhou = true
    if m.prontoEm > 0 and st = "buffering" and m.bufDesde > 0 and agora - m.bufDesde > 20000 then falhou = true
    if m.prontoEm > 0 and st = "playing"
        posi = m.video.position
        if posi = m.ultPos
            m.parado = m.parado + 1
            if m.parado >= 20 then falhou = true
        else
            m.parado = 0
        end if
        m.ultPos = posi
    end if
    if falhou
        m.parado = 0
        Pl_ProximaTentativa()
    end if
end sub

sub Pl_MarcarRecente()
    if m.canal < 0 or m.modoVideo <> "cheio" or m.prontoEm = 0 or Pl_Ms() - m.prontoEm < 8000 then return
    k = m.canais[m.canal]
    p = Guia_Atual(m.canal)
    titulo = k.n
    ico = ""
    fim = 0
    if p <> invalid
        titulo = p.t
        ico = p.i
        fim = p.b
    end if
    if m.marcadoChave = k.k and m.marcadoTitulo = titulo then return
    m.marcadoChave = k.k
    m.marcadoTitulo = titulo
    Cfg_RecenteMarcar(k.k, k.n, titulo, ico, fim)
    m.recCartoes = invalid
end sub

sub Pl_AlternarFavorito(c as integer)
    if c < 0 or c >= m.canais.Count() then return
    on = Cfg_FavoritoAlternar(m.canais[c].k)
    if on then Toast(Lg("Agregado a favoritos")) else Toast(Lg("Quitado de favoritos"))
    if m.grupoSel = -2 then Lista_Filtro()
end sub

sub Pl_Zap(d as integer)
    n = m.canais.Count()
    if n = 0 then return
    posi = Lista_Pos(m.canal)
    nf = m.filtro.Count()
    if posi >= 0 and nf > 0
        c = m.filtro[((posi + d) mod nf + nf) mod nf]
    else if m.canal < 0
        c = 0
    else
        c = ((m.canal + d) mod n + n) mod n
    end if
    m.adiarAbertura = true
    Pl_Ir(c, 0)
    m.adiarAbertura = false
end sub

sub Pl_Anterior()
    c = Lista_Canal(m.cfg.anterior)
    if c < 0
        Toast(Lg("No hay canal anterior"))
        return
    end if
    Pl_Ir(c, 0)
end sub

sub Pl_AbrirLista()
    m.listaAberta = true
    m.barraAte = 0
    m.listaMexeuEm = Pl_Ms()
    posi = Lista_Pos(m.canal)
    if posi < 0 and m.grupoSel >= 0
        m.grupoSel = -1
        Lista_Filtro()
        posi = Lista_Pos(m.canal)
    end if
    if posi < 0 then posi = 0
    m.listaSel = posi
    m.listaTopo = posi - 3
    if m.listaTopo < 0 then m.listaTopo = 0
end sub

function Pl_BarraProg() as integer
    lista = Guia_Progs(m.canal)
    if lista = invalid or lista.Count() = 0 then return -1
    agora = AgoraS()
    p = Guia_ProgEm(lista, agora)
    if p < 0
        p = lista.Count() - 1
        for i = 0 to lista.Count() - 1
            if lista[i].a > agora
                p = i
                exit for
            end if
        end for
    end if
    p = p + m.barraOffset
    if p < 0
        m.barraOffset = m.barraOffset - p
        p = 0
    end if
    if p >= lista.Count()
        m.barraOffset = m.barraOffset - (p - (lista.Count() - 1))
        p = lista.Count() - 1
    end if
    return p
end function

function Pl_Tecla(k as string) as boolean
    agora = Pl_Ms()
    if m.listaAberta then return Pl_TeclaLista(k)
    if k = "OK"
        antes = m.okEm
        m.okEm = agora
        if antes > 0 and agora - antes < 420
            m.okEm = 0
            Pl_AbrirLista()
        else if m.semSinal
            m.semSinal = false
            m.opcoesTentadas = 0
            m.tentativa = 0
            m.religou = 0
            Pl_IniciarOpcao()
        else if m.barraAte = 0
            m.barraAte = agora + 6000
            m.barraOffset = 0
            m.barraInfo = false
        else if m.barraOffset <> 0
            m.barraOffset = 0
            m.barraAte = agora + 5000
        else
            m.barraAte = 0
            m.barraInfo = false
        end if
    else if k = "left" or k = "right"
        if m.barraAte = 0 then m.barraOffset = 0
        if k = "right" then m.barraOffset = m.barraOffset + 1 else m.barraOffset = m.barraOffset - 1
        Pl_BarraProg()
        m.barraAte = agora + 8000
    else if k = "up"
        Pl_Zap(1)
        return true
    else if k = "down"
        Pl_Zap(-1)
        return true
    else if k = "rewind"
        Pl_MudarOpcao(-1)
    else if k = "fastforward"
        Pl_MudarOpcao(1)
    else if k = "replay"
        Pl_Anterior()
        return true
    else if k = "play"
        Pl_AbrirLista()
    else if k = "options"
        Menu_Player()
        return true
    else if k = "back"
        if m.barraAte > 0
            m.barraAte = 0
            m.barraInfo = false
            m.barraOffset = 0
        else
            Ini_Ir(true)
            return true
        end if
    end if
    App_Pintar()
    return true
end function

function Pl_TeclaLista(k as string) as boolean
    m.listaMexeuEm = Pl_Ms()
    n = m.filtro.Count()
    if k = "up"
        if m.listaSel > 0 then m.listaSel = m.listaSel - 1 else m.listaSel = n - 1
    else if k = "down"
        if m.listaSel < n - 1 then m.listaSel = m.listaSel + 1 else m.listaSel = 0
    else if k = "rewind"
        m.listaSel = m.listaSel - 8
        if m.listaSel < 0 then m.listaSel = 0
    else if k = "fastforward"
        m.listaSel = m.listaSel + 8
        if m.listaSel >= n then m.listaSel = n - 1
    else if k = "left" or k = "right"
        d = 1
        if k = "left" then d = -1
        Lista_MudarGrupo(d)
        m.listaSel = 0
        m.listaTopo = 0
    else if k = "OK" and n > 0
        c = m.filtro[m.listaSel]
        if c = m.canal and not m.semSinal then m.listaAberta = false else Pl_Tocar(c, 0, "cheio")
    else if k = "options" and n > 0
        Menu_Lista(m.filtro[m.listaSel])
        return true
    else if k = "back" or k = "play"
        m.listaAberta = false
    end if
    App_Pintar()
    return true
end function

sub Pl_Atualizar()
    agora = Pl_Ms()
    if m.listaAberta
        n = m.filtro.Count()
        if m.listaSel >= n then m.listaSel = n - 1
        if m.listaSel < 0 then m.listaSel = 0
        if m.listaSel < m.listaTopo then m.listaTopo = m.listaSel
        if m.listaSel >= m.listaTopo + 8 then m.listaTopo = m.listaSel - 7
        if m.listaTopo < 0 then m.listaTopo = 0
        if agora - m.listaMexeuEm > 20000 then m.listaAberta = false
    end if
    if m.barraOffset = 0 and not m.barraInfo and m.barraAte > 0 and agora > m.barraAte then m.barraAte = 0
end sub

sub Pl_Pintar()
    Pl_Atualizar()
    m.pvBorda.visible = false
    tocando = m.canal >= 0 and not m.semSinal
    Ui_SpinnerVer(m.plSpin, tocando and m.prontoEm = 0 and not m.listaAberta)
    m.plSemTit.visible = m.canal >= 0 and m.semSinal
    m.plSemSub.visible = m.plSemTit.visible
    if m.plSemTit.visible
        m.plSemTit.text = Lg("Este canal no está disponible")
        m.plSemSub.text = Lg("Probamos todas sus opciones sin éxito.")
    end if
    Pl_PintarBarra()
    Pl_PintarLista()
end sub

sub Pl_PintarBarra()
    if m.canal < 0 or m.barraAte = 0 or m.listaAberta
        m.bar.visible = false
        return
    end if
    m.bar.visible = true
    agora = AgoraS()
    k = m.canais[m.canal]
    lista = Guia_Progs(m.canal)
    pr = Pl_BarraProg()
    p = invalid
    if pr >= 0 then p = lista[pr]
    nOp = k.ops.Count()
    navegando = m.barraOffset <> 0
    m.barLogo.uri = k.l
    m.barLogo.nome = k.n
    m.barNum.text = Lista_Numero(m.canal).ToStr()
    nome = k.n
    if nOp > 1 then nome = nome + "   ·   " + Tf("Opción {n} de {t}", { n: m.opcao + 1, t: nOp })
    m.barNome.text = nome
    m.barHora.text = Ui_Hora(agora)
    vivo = false
    if p <> invalid then vivo = p.a <= agora and p.b > agora
    if navegando
        if p <> invalid and p.a > agora then badge = Lg("MÁS TARDE") else badge = Lg("ANTES")
        corB = Hx("4A5060")
    else
        badge = Lg("EN VIVO")
        corB = Hx("E5484D")
    end if
    bw = Ui_Larg("g23b", badge) + 32
    if bw < 124 then bw = 124
    Ui_CaixaPor(m.barBadgeCx, 328, 824, bw, 36, 7, corB, 1)
    m.barBadge.width = bw
    m.barBadge.text = badge
    info = []
    if m.prontoEm > 0
        h = Pl_Altura()
        if h > 0 then info.Push(h.ToStr() + "p")
    end if
    o = Pl_Op()
    if o <> invalid and Stp_Es(o.u) then info.Push(Stp_Etiqueta(o.u))
    if Cfg_Favorito(k.k) then info.Push("★ " + Lg("Favorito"))
    m.barInfo.translation = [328 + bw + 14, 824]
    m.barInfo.text = info.Join("   ·   ")
    m.barSino.visible = false
    if p <> invalid
        m.barTit.text = p.t
        if Cfg_AvisoExiste(k.k, p.a)
            w = Ui_Larg("titulo3", p.t)
            if w > 1250 then w = 1250
            m.barSino.translation = [328 + w + 18, 878]
            m.barSino.visible = true
        end if
        m.barIni.text = Ui_Hora(p.a)
        m.barFim.text = Ui_Hora(p.b)
        m.barIni.visible = true
        m.barFim.visible = true
        m.barTrilho.visible = true
        frac = 0
        if not navegando and vivo then frac = (agora - p.a) / (p.b - p.a)
        if p.b <= agora then frac = 1
        m.barCheio.visible = frac > 0
        if frac > 0
            fw = 1350 * frac
            if fw < 6 then fw = 6
            Ui_CaixaPor(m.barCheio, 328, 984, fw, 6, 3, "0xFFFFFFFF", 1)
        end if
    else
        m.barTit.text = k.n
        m.barIni.visible = false
        m.barFim.visible = false
        m.barTrilho.visible = false
        m.barCheio.visible = false
    end if
    q = invalid
    if p <> invalid and pr + 1 < lista.Count() then q = lista[pr + 1]
    if navegando and p <> invalid
        t = Ui_Dia(p.a) + "  ·  " + Ui_Faixa(p.a, p.b)
        if Cfg_AvisoExiste(k.k, p.a) then t = t + "  ·  " + Lg("Con aviso")
        m.barProx.text = t
    else if q <> invalid
        m.barProx.text = Lg("A continuación") + ":  " + q.t + "  ·  " + Ui_Hora(q.a)
    else if p = invalid
        m.barProx.text = Lg("Sin información de programación")
    else
        g = ""
        if k.g >= 0 and k.g < m.grupos.Count() then g = m.grupos[k.g]
        m.barProx.text = g
    end if
    m.barDesc.visible = false
    if p <> invalid and (m.barraInfo or navegando) and (p.d <> "" or p.s <> "")
        m.barDesc.visible = true
        y = 600
        m.barDescSub.visible = p.s <> ""
        if p.s <> ""
            m.barDescSub.text = p.s
            y = y + 40
            m.barDescTxt.maxLines = 2
        else
            m.barDescTxt.maxLines = 3
        end if
        m.barDescTxt.translation = [100, y]
        m.barDescTxt.text = p.d
    end if
end sub

function Pl_Altura() as integer
    if m.video.hasField("streamingSegment")
        s = m.video.streamingSegment
        if type(s) = "roAssociativeArray"
            h = ToInt(s.height, 0)
            if h > 0 then return h
        end if
    end if
    return 0
end function

sub Pl_PintarLista()
    if not m.listaAberta
        m.lst.visible = false
        return
    end if
    m.lst.visible = true
    agora = AgoraS()
    m.lstTitulo.text = Lg("Canales")
    gn = Lista_GrupoNome(m.grupoSel)
    m.lstGrupo.text = gn
    w = Ui_Larg("headline", gn)
    if w > 500 then w = 500
    m.lstSetaD.translation = [104 + w + 16, 82]
    n = m.filtro.Count()
    m.lstConta.text = n.ToStr()
    m.lstVazio.visible = n = 0
    if n = 0
        if m.grupoSel = -2 then m.lstVazio.text = Lg("Aún no tienes favoritos. Agrégalos desde el menú *") else m.lstVazio.text = Lg("No hay canales en este grupo")
    end if
    for i = 0 to 7
        row = m.lstLinhas[i]
        idx = m.listaTopo + i
        if idx >= n
            row.g.visible = false
        else
            row.g.visible = true
            c = m.filtro[idx]
            k = m.canais[c]
            f = idx = m.listaSel
            row.cx.visible = f
            row.num.text = Lista_Numero(c).ToStr()
            if f then row.num.color = Hx("3A4660") else row.num.color = Hx("6B7790")
            row.logo.uri = k.l
            row.logo.nome = k.n
            fav = Cfg_Favorito(k.k)
            row.estrela.visible = fav
            if f then row.estrela.color = Hx("C08A00") else row.estrela.color = Hx("F5C542")
            if fav
                row.nome.translation = [240, 14]
                row.nome.width = 386
            else
                row.nome.translation = [206, 14]
                row.nome.width = 420
            end if
            row.nome.text = k.n
            if f then row.nome.color = Hx("0B1020") else row.nome.color = "0xFFFFFFFF"
            p = Guia_Atual(c)
            if p <> invalid
                row.prog.text = p.t
                fr = (agora - p.a) / (p.b - p.a)
                if fr < 0 then fr = 0
                if fr > 1 then fr = 1
                row.trilho.visible = true
                if f then row.trilho.blendColor = Hx("0B1020") else row.trilho.blendColor = "0xFFFFFFFF"
                if f then row.trilho.opacity = 0.15 else row.trilho.opacity = 0.12
                row.cheio.visible = fr > 0
                fw = 404 * fr
                if fw < 4 then fw = 4
                if f then cc = Hx("3D8BFF") else cc = Hx("7CC4FF")
                Ui_CaixaPor(row.cheio, 206, 82, fw, 4, 2, cc, 1)
            else
                g = ""
                if k.g >= 0 and k.g < m.grupos.Count() then g = m.grupos[k.g]
                row.prog.text = g
                row.trilho.visible = false
                row.cheio.visible = false
            end if
            if f then row.prog.color = Hx("3A4660") else row.prog.color = Hx("A9B4C8")
            row.marca.visible = c = m.canal
        end if
    end for
    Ui_Teclas(m.lstTeclas, 680, 1010, [["OK", Lg("Ver")], ["LR", Lg("Grupo")], ["OPC", Lg("Opciones")]])
    Guia_Enviar()
end sub
