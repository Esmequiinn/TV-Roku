function G_Pps() as float
    return (1840.0 - 456.0) / 7200.0
end function

sub Ini_Construir()
    g = m.gInicio
    m.iCab = g.createChild("Group")
    marca = m.iCab.createChild("Poster")
    marca.uri = "pkg:/images/tv_logo.png"
    marca.translation = [80, 40]
    marca.width = 64
    marca.height = 64
    m.iAjCaixa = Ui_Caixa(m.iCab, 168, 46, 200, 52, 26, Hx("1A2540"))
    m.iAjIcone = Ui_Icone(m.iCab, "settings_2", 186, 59, 26, "0xFFFFFFFF")
    m.iAjTxt = Ui_Txt(m.iCab, "body", 222, 46, 0, "0xFFFFFFFF")
    m.iAjTxt.height = 52
    m.iAjTxt.vertAlign = "center"
    m.iHora = Ui_Txt(m.iCab, "headline", 1240, 46, 600, "0xFFFFFFFF", "right")
    m.iData = Ui_Txt(m.iCab, "caption", 900, 60, 600, Hx("A9B4C8"), "right")
    m.iGuiaBytes = Ui_Txt(m.iCab, "caption2", 1040, 108, 800, Hx("6B7790"), "right")
    m.iFil = g.createChild("Group")
    m.iGuiaTit = Ui_Txt(g, "row", 80, 0, 1700, Hx("C9D3E3"))
    m.iGuiaSub = Ui_Txt(g, "caption", 80, 0, 1700, Hx("6B7790"))
    m.iGuiaVeu = Ui_Veu(g, 0, 960, 1920, 120, 0.9)
    m.iGuiaSeta = Ui_Txt(g, "caption", 0, 1030, 1920, Hx("A9B4C8"), "center")
    m.iEstado = g.createChild("Group")
    m.iEstSpin = Ui_Spinner(m.iEstado, 960, 500, 34)
    m.iEstTxt = Ui_Txt(m.iEstado, "cwtitulo", 0, 570, 1920, Hx("A9B4C8"), "center")
    m.iEstTit = Ui_Txt(m.iEstado, "headline", 0, 430, 1920, "0xFFFFFFFF", "center")
    m.iEstSub = Ui_Txt(m.iEstado, "caption", 0, 494, 1920, Hx("A9B4C8"), "center")
    m.iEstBtn = Ui_Caixa(m.iEstado, 760, 560, 400, 76, 38, "0xFFFFFFFF")
    m.iEstBtnTxt = Ui_Txt(m.iEstado, "body", 760, 560, 400, "0x0B1020FF", "center")
    m.iEstBtnTxt.height = 76
    m.iEstBtnTxt.vertAlign = "center"
    Ini_ConstruirGuia()
    m.zona = "fileiras"
    m.filFoco = 0
    m.filSel = { r: 0, f: 0 }
    m.filRolar = { r: 0, f: 0 }
    m.gSel = 0
    m.gTopo = 0
    m.gProg = -1
    m.gIni = 0
    m.gTempo = 0
    m.previaUltimo = -1
    m.recCartoes = invalid
    m.futCartoes = []
    m.filSig = ""
end sub

sub Ini_ConstruirGuia()
    g = m.gInicio.createChild("Group")
    m.iGuia = g
    m.pvBorda = Ui_Caixa(m.camadaSob, 78, 54, 772, 436, 18, "0x000000FF")
    m.pvBorda.visible = false
    m.pvPainel = g.createChild("Group")
    Ui_Caixa(m.pvPainel, 80, 56, 768, 432, 17, Hx("0E1628"))
    m.pvLogo = Ui_Logo(m.pvPainel, 294, 166, 340, 200)
    m.pvLogo.a = 0.8
    m.pvSemSinal = Ui_Txt(m.pvPainel, "caption", 80, 428, 768, Hx("A9B4C8"), "center")
    m.pvSpin = Ui_Spinner(g, 464, 272, 30)
    m.pvBadge = g.createChild("Group")
    m.pvBadgeCx = Ui_Caixa(m.pvBadge, 96, 430, 300, 42, 21, "0x000000FF", 0.7)
    m.pvBadgeTxt = Ui_Txt(m.pvBadge, "g22m", 116, 430, 688, "0xFFFFFFFF")
    m.pvBadgeTxt.height = 42
    m.pvBadgeTxt.vertAlign = "center"
    m.inPosterM = Ui_Mascara(g, 1620, 56, 220, 330, "pkg:/images/mask_poster.png")
    m.inPoster = Ui_Img(m.inPosterM, 0, 0, 220, 330)
    m.inLogo = Ui_Logo(g, 900, 60, 110, 62)
    m.inCanal = Ui_Txt(g, "cwtitulo", 1030, 74, 800, Hx("DCE6F5"))
    m.inTitulo = Ui_Txt(g, "titulo3", 900, 152, 940, "0xFFFFFFFF")
    m.inMeta = Ui_Txt(g, "detmeta", 900, 222, 940, Hx("A9B4C8"))
    m.inSino = Ui_Icone(g, "bell", 0, 223, 28, Hx("7CC4FF"))
    m.inFut = Ui_Txt(g, "g20b", 0, 225, 200, Hx("6EE7A8"))
    m.inTrilho = g.createChild("Poster")
    m.inCheio = g.createChild("Poster")
    m.inSub = Ui_Txt(g, "g22m", 900, 0, 940, Hx("DCE6F5"))
    m.inDesc = Ui_Bloco(g, "caption", 900, 0, 940, 4, 31, Hx("A9B4C8"))
    m.inTeclas = g.createChild("Group")
    m.gChip = Ui_Caixa(g, 80, 524, 360, 46, 23, Hx("1A2540"))
    m.gChipTxt = Ui_Txt(g, "g22m", 100, 524, 320, "0xFFFFFFFF")
    m.gChipTxt.height = 46
    m.gChipTxt.vertAlign = "center"
    m.gHoras = []
    for i = 0 to 3
        tk = Ui_Rect(g, 0, 530, 2, 34, "0xFFFFFFFF", 0.12)
        lb = Ui_Txt(g, "g22m", 0, 534, 200, Hx("A9B4C8"))
        m.gHoras.Push({ tk: tk, lb: lb })
    end for
    m.gVazio = Ui_Bloco(g, "body", 80, 624, 1700, 2, 34, Hx("A9B4C8"))
    m.gLinhas = []
    for i = 0 to 4
        y = 584 + i * 92
        lgr = g.createChild("Group")
        lgr.translation = [0, y]
        lin = { g: lgr }
        lin.cx = Ui_Caixa(lgr, 80, 0, 360, 84, 10, Hx("101829"))
        lin.num = Ui_Txt(lgr, "g22m", 96, 0, 70, Hx("6B7790"))
        lin.num.height = 84
        lin.num.vertAlign = "center"
        lin.logo = Ui_Logo(lgr, 156, 12, 100, 60)
        lin.estrela = Ui_Txt(lgr, "g22m", 270, 0, 30, Hx("F5C542"))
        lin.estrela.height = 84
        lin.estrela.vertAlign = "center"
        lin.estrela.text = "★"
        lin.nome = Ui_Txt(lgr, "g22m", 270, 0, 156, Hx("C9D3E3"))
        lin.nome.height = 84
        lin.nome.vertAlign = "center"
        lin.marca = Ui_Caixa(lgr, 80, 14, 5, 56, 2, Hx("7CC4FF"))
        lin.ps = []
        for k = 0 to 9
            pg = lgr.createChild("Group")
            cel = { g: pg }
            cel.cx = Ui_Caixa(pg, 0, 0, 100, 84, 10, Hx("121B30"))
            cel.sino = Ui_Icone(pg, "bell", 0, 16, 24, Hx("7CC4FF"))
            cel.tit = Ui_Txt(pg, "body", 0, 14, 100, "0xFFFFFFFF")
            cel.hora = Ui_Txt(pg, "caption2", 0, 48, 100, Hx("6B7790"))
            cel.ponto = Ui_Caixa(pg, 0, 10, 6, 6, 3, Hx("6EE7A8"))
            pg.visible = false
            lin.ps.Push(cel)
        end for
        m.gLinhas.Push(lin)
    end for
    m.gAgora = Ui_Rect(g, 0, 564, 3, 516, Hx("7CC4FF"), 0.9)
    m.gAgoraPt = Ui_Caixa(g, 0, 558, 12, 12, 5, Hx("7CC4FF"))
    Ui_Veu(g, 0, 1020, 1920, 60, 0.7)
end sub

function Ini_NaGuia() as boolean
    return m.zona = "guia" or (m.zona = "fileiras" and Ini_NFil() = 0)
end function

function Ini_NFil() as integer
    n = 0
    if m.recCartoes <> invalid and m.recCartoes.Count() > 0 then n = n + 1
    if m.futCartoes.Count() > 0 then n = n + 1
    return n
end function

function Ini_Fileiras() as object
    out = []
    if m.recCartoes <> invalid and m.recCartoes.Count() > 0 then out.Push("r")
    if m.futCartoes.Count() > 0 then out.Push("f")
    return out
end function

function Ini_Cartoes(f as string) as object
    if f = "r" then return m.recCartoes
    return m.futCartoes
end function

sub Rec_Montar()
    out = []
    agora = AgoraS()
    for each r in m.recentes
        fim = ToInt(r.f, 0)
        ok = true
        if fim > 0
            if fim <= agora then ok = false
        else if ToInt(r.q, 0) + 3 * 3600 <= agora
            ok = false
        end if
        if ok
            c = Lista_Canal(Str_Of(r.k))
            if c >= 0 then out.Push({ tipo: "r", canal: c, k: Str_Of(r.k), t: Str_Of(r.t), cn: Str_Of(r.c), i: Str_Of(r.i), q: ToInt(r.q, 0) })
        end if
    end for
    m.recCartoes = out
end sub

sub Fut_Montar()
    m.futEm = AgoraS()
    out = []
    if m.canais.Count() = 0 or type(m.fut) <> "roArray" then
        m.futCartoes = out
        return
    end if
    porE = {}
    for i = 0 to m.canais.Count() - 1
        e = m.canais[i].e
        if e <> ""
            if not porE.DoesExist(e) then porE[e] = []
            porE[e].Push(i)
        end if
    end for
    agora = AgoraS()
    visto = {}
    for each p in m.fut
        lst = porE[p.k]
        if lst <> invalid and p.b > agora and p.a <= agora + 26 * 3600
            for each c in lst
                chave = p.a.ToStr() + "|" + p.t
                if visto.DoesExist(chave)
                    out[visto[chave]].extras = out[visto[chave]].extras + 1
                else
                    visto[chave] = out.Count()
                    out.Push({ tipo: "f", canal: c, a: p.a, b: p.b, t: p.t, s: p.s, c: p.c, extras: 0, cn: m.canais[c].n, k: m.canais[c].k })
                end if
            end for
        end if
    end for
    vivos = []
    prox = []
    for each c in out
        if c.a <= agora then vivos.Push(c) else prox.Push(c)
    end for
    vivos.SortBy("a")
    prox.SortBy("a")
    vivos.Append(prox)
    while vivos.Count() > 40
        vivos.Pop()
    end while
    m.futCartoes = vivos
end sub

function Ini_Sig() as string
    s = []
    for each f in Ini_Fileiras()
        for each c in Ini_Cartoes(f)
            s.Push(f + c.k + c.t + Str_Of(c.i))
        end for
        s.Push("#")
    end for
    return s.Join("|")
end function

sub Ini_MontarFileiras()
    if m.recCartoes = invalid then Rec_Montar()
    sig = Ini_Sig()
    if sig = m.filSig then return
    m.filSig = sig
    m.iFil.removeChildrenIndex(m.iFil.getChildCount(), 0)
    m.filNos = {}
    y = 170
    for each f in Ini_Fileiras()
        tit = Ui_Txt(m.iFil, "row", 80, y, 1700, Hx("C9D3E3"))
        if f = "r" then tit.text = Lg("Visto recientemente") else tit.text = Lg("Fútbol en vivo y próximo")
        fila = m.iFil.createChild("Group")
        fila.translation = [-m.filRolar[f], y + 56]
        nos = []
        cs = Ini_Cartoes(f)
        for j = 0 to cs.Count() - 1
            cg = fila.createChild("Group")
            cg.translation = [80 + j * 432, 0]
            if f = "r" then nos.Push(Card_Rec(cg, cs[j])) else nos.Push(Card_Fut(cg, cs[j]))
        end for
        m.filNos[f] = { tit: tit, fila: fila, nos: nos }
        y = y + 412
    end for
    m.filFimY = y
    if m.filFoco >= Ini_NFil() then m.filFoco = Ini_NFil() - 1
    if m.filFoco < 0 then m.filFoco = 0
end sub

function Card_Rec(g as object, c as object) as object
    n = {}
    mk = Ui_Mascara(g, 0, 0, 400, 225, "pkg:/images/mask_card.png")
    fundo = Ui_Img(mk, 0, 0, 400, 225)
    fundo.uri = "pkg:/images/tv_card.png"
    n.arte = Ui_Img(mk, 0, 0, 400, 225)
    n.veu = Ui_Veu(mk, 0, 101, 400, 124, 0.75)
    n.posterM = Ui_Mascara(g, 232, 14, 132, 198, "pkg:/images/mask_poster_p.png")
    n.poster = Ui_Img(n.posterM, 0, 0, 132, 198)
    n.logoG = Ui_Logo(g, 90, 50, 220, 125)
    n.logoP = Ui_Logo(g, 18, 165, 84, 44)
    n.logoM = Ui_Logo(g, 28, 60, 190, 100)
    n.anel = Ui_Anel(g, 13)
    n.tit = Ui_Txt(g, "cwtitulo", 4, 243, 392, "0xFFFFFFFF")
    n.meta = Ui_Txt(g, "cwmeta", 4, 281, 392, Hx("A9B4C8"))
    return n
end function

function Card_Fut(g as object, c as object) as object
    n = {}
    mk = Ui_Mascara(g, 0, 0, 400, 225, "pkg:/images/mask_card.png")
    fundo = Ui_Img(mk, 0, 0, 400, 225)
    fundo.uri = "pkg:/images/tv_futbol.png"
    n.badgeCx = Ui_Caixa(g, 18, 18, 120, 36, 18, Hx("E5484D"))
    n.badge = Ui_Txt(g, "g20b", 32, 18, 300, "0xFFFFFFFF")
    n.badge.height = 36
    n.badge.vertAlign = "center"
    n.sino = Ui_Icone(g, "bell", 350, 22, 28, "0xFFFFFFFF")
    n.titulo = Ui_Bloco(g, "g28b", 22, 74, 356, 2, 34, "0xFFFFFFFF")
    n.logo = Ui_Logo(g, 20, 167, 76, 42)
    n.canal = Ui_Txt(g, "caption", 108, 175, 220, Hx("DCE6F5"))
    n.extras = Ui_Txt(g, "caption", 0, 175, 80, Hx("A9B4C8"))
    n.trilho = g.createChild("Poster")
    n.cheio = g.createChild("Poster")
    n.anel = Ui_Anel(g, 13)
    n.tit = Ui_Txt(g, "cwtitulo", 4, 243, 392, "0xFFFFFFFF")
    n.meta = Ui_Txt(g, "cwmeta", 4, 281, 392, Hx("A9B4C8"))
    return n
end function

function Ini_Relativo(q as integer) as string
    d = AgoraS() - q
    if d < 3600
        n = Int(d / 60)
        if n < 1 then n = 1
        return Tf("hace {n} min", { n: n })
    end if
    if d < 86400 then return Tf("hace {n} h", { n: Int(d / 3600) })
    return Tf("hace {n} días", { n: Int(d / 86400) })
end function

sub Pintar_Rec(n as object, c as object, foco as boolean)
    logo = m.canais[c.canal].l
    arte = Arte_De(c.t)
    poster = ""
    fundo = ""
    if arte <> invalid
        poster = Str_Of(arte.p)
        fundo = Str_Of(arte.b)
    end if
    img = fundo
    if img = "" then img = c.i
    n.arte.uri = img
    n.arte.visible = img <> ""
    n.posterM.visible = img = "" and poster <> ""
    if n.posterM.visible then n.poster.uri = poster
    n.logoM.visible = n.posterM.visible
    n.logoG.visible = img = "" and poster = ""
    n.logoP.visible = img <> ""
    n.veu.visible = img <> ""
    for each lgr in [n.logoM, n.logoG, n.logoP]
        if lgr.visible
            lgr.uri = logo
            lgr.nome = c.cn
        end if
    end for
    if foco then Ui_AnelEm(n.anel, 0, 0, 400, 225) else n.anel.visible = false
    n.tit.text = c.t
    n.meta.text = c.cn + " · " + Ini_Relativo(c.q)
end sub

sub Pintar_Fut(n as object, c as object, foco as boolean)
    agora = AgoraS()
    vivo = c.a <= agora
    if vivo
        txt = Lg("EN VIVO")
        corB = Hx("E5484D")
        alfa = 1.0
    else
        txt = Ui_Dia(c.a) + " " + Ui_Hora(c.a)
        corB = "0x000000FF"
        alfa = 0.55
    end if
    n.badge.text = txt
    Ui_CaixaPor(n.badgeCx, 18, 18, Ui_Larg("g20b", txt) + 28, 36, 18, corB, alfa)
    n.sino.visible = not vivo and Cfg_AvisoExiste(c.k, c.a)
    n.titulo.text = c.t
    n.logo.uri = m.canais[c.canal].l
    n.logo.nome = c.cn
    n.canal.text = c.cn
    if c.extras > 0
        n.extras.text = "+" + c.extras.ToStr()
        w = Ui_Larg("caption", c.cn)
        if w > 220 then w = 220
        n.extras.translation = [116 + w, 175]
        n.extras.visible = true
    else
        n.extras.visible = false
    end if
    if vivo and c.b > c.a
        Ui_Progresso(n.trilho, n.cheio, 20, 215, 360, 4, (agora - c.a) / (c.b - c.a))
        n.trilho.visible = true
    else
        n.trilho.visible = false
        n.cheio.visible = false
    end if
    if foco then Ui_AnelEm(n.anel, 0, 0, 400, 225) else n.anel.visible = false
    liga = c.s
    if liga = "" and c.c <> ""
        partes = c.c.Split("|")
        liga = partes[partes.Count() - 1].Trim()
    end if
    if liga = "" then liga = Lg("Fútbol")
    n.tit.text = liga
    n.meta.text = Ui_Faixa(c.a, c.b) + " · " + c.cn
end sub

sub Ini_PintarCab()
    m.iCab.visible = true
    agora = AgoraS()
    dt = Ui_Local(agora)
    m.iHora.text = Ui_Hora(agora)
    m.iData.text = Ui_DiaSemana(dt.GetDayOfWeek()) + " " + dt.GetDayOfMonth().ToStr()
    w = Ui_Larg("headline", m.iHora.text)
    m.iData.translation = [1840 - w - 20 - 600, 60]
    topo = m.zona = "topo"
    m.iAjTxt.text = Lg("Ajustes")
    larg = Ui_Larg("body", m.iAjTxt.text) + 80
    if topo then cor = "0xFFFFFFFF" else cor = Hx("1A2540")
    Ui_CaixaPor(m.iAjCaixa, 168, 46, larg, 52, 26, cor, 1)
    if topo then m.iAjIcone.blendColor = Hx("0B1020") else m.iAjIcone.blendColor = "0xFFFFFFFF"
    if topo then m.iAjTxt.color = Hx("0B1020") else m.iAjTxt.color = "0xFFFFFFFF"
    if m.guiaEstado = "rede"
        m.iGuiaBytes.text = Tf("Actualizando guía… {n} MB", { n: Ini_Mb(m.guiaBytes) })
    else
        m.iGuiaBytes.text = ""
    end if
end sub

function Ini_Mb(b as integer) as string
    v = b / 1048576.0
    i = Int(v)
    d = Int((v - i) * 10)
    return i.ToStr() + "." + d.ToStr()
end function

sub Ini_Pintar()
    m.pvBorda.visible = false
    if m.canais.Count() = 0
        m.iFil.visible = false
        m.iGuia.visible = false
        m.iGuiaTit.visible = false
        m.iGuiaSub.visible = false
        m.iGuiaVeu.visible = false
        m.iGuiaSeta.visible = false
        Ini_PintarCab()
        m.iEstado.visible = true
        carregando = m.listaEstado <> "erro"
        Ui_SpinnerVer(m.iEstSpin, carregando)
        m.iEstTxt.visible = carregando
        m.iEstTit.visible = not carregando
        m.iEstSub.visible = not carregando
        m.iEstBtn.visible = not carregando
        m.iEstBtnTxt.visible = not carregando
        if carregando
            if m.listaEstado = "rede" and m.listaTask <> invalid and m.listaTask.bytes > 0
                m.iEstTxt.text = Tf("Descargando lista… {n} MB", { n: Ini_Mb(m.listaTask.bytes) })
            else
                m.iEstTxt.text = Lg("Cargando canales…")
            end if
        else
            m.iEstTit.text = Lg("No se pudo cargar la lista")
            if m.listaErro <> "" then m.iEstSub.text = Lg(m.listaErro) else m.iEstSub.text = Lg("Revisa la dirección en Ajustes")
            m.iEstBtnTxt.text = Lg("Abrir ajustes")
        end if
        return
    end if
    m.iEstado.visible = false
    Ui_SpinnerVer(m.iEstSpin, false)
    Ini_MontarFileiras()
    if Ini_NaGuia()
        m.iCab.visible = false
        m.iFil.visible = false
        m.iGuiaTit.visible = false
        m.iGuiaSub.visible = false
        m.iGuiaVeu.visible = false
        m.iGuiaSeta.visible = false
        m.iGuia.visible = true
        Ini_PintarGuia()
        return
    end if
    m.iGuia.visible = false
    Ui_SpinnerVer(m.pvSpin, false)
    Ini_PintarCab()
    m.iFil.visible = true
    fs = Ini_Fileiras()
    for i = 0 to fs.Count() - 1
        f = fs[i]
        nf = m.filNos[f]
        cs = Ini_Cartoes(f)
        focoFil = m.zona = "fileiras" and m.filFoco = i
        if focoFil then nf.tit.color = "0xFFFFFFFF" else nf.tit.color = Hx("C9D3E3")
        sel = m.filSel[f]
        if sel >= cs.Count() then sel = cs.Count() - 1
        if sel < 0 then sel = 0
        m.filSel[f] = sel
        alvo = 0
        if sel > 2 then alvo = (sel - 2) * 432
        n = cs.Count()
        if n > 4 and alvo > (n - 4) * 432 + 40 then alvo = (n - 4) * 432 + 40
        if n <= 4 then alvo = 0
        if alvo <> m.filRolar[f]
            m.filRolar[f] = alvo
            Ui_Deslizar(nf.fila, [-alvo, nf.fila.translation[1]])
        end if
        for j = 0 to cs.Count() - 1
            x = 80 + j * 432 - alvo
            vis = x < 1920 and x + 400 > 0
            if vis
                if f = "r" then Pintar_Rec(nf.nos[j], cs[j], focoFil and j = sel) else Pintar_Fut(nf.nos[j], cs[j], focoFil and j = sel)
            end if
        end for
    end for
    y = m.filFimY
    if y < 1000
        m.iGuiaTit.visible = true
        m.iGuiaSub.visible = true
        m.iGuiaVeu.visible = false
        m.iGuiaSeta.visible = false
        m.iGuiaTit.translation = [80, y]
        m.iGuiaTit.text = Lg("Guía de programación")
        m.iGuiaSub.translation = [80, y + 46]
        m.iGuiaSub.text = Lg("Baja para ver qué hay en tus canales")
    else
        m.iGuiaTit.visible = false
        m.iGuiaSub.visible = false
        m.iGuiaVeu.visible = true
        m.iGuiaSeta.visible = true
        m.iGuiaSeta.text = Lg("▼  Guía de programación")
    end if
end sub

sub Ui_Deslizar(no as object, alvo as object)
    if not no.hasField("animdesl")
        an = no.getParent().createChild("Animation")
        an.duration = 0.2
        an.easeFunction = "outCubic"
        it = an.createChild("Vector2DFieldInterpolator")
        it.key = [0.0, 1.0]
        if no.id = "" then no.id = "dz" + Rnd(1000000).ToStr()
        it.fieldToInterp = no.id + ".translation"
        no.addFields({ animdesl: an })
    end if
    an = no.animdesl
    an.control = "stop"
    it = an.getChild(0)
    it.keyValue = [no.translation, alvo]
    an.control = "start"
end sub

sub Ini_GarantirVisivel()
    lista = Guia_Progs(m.filtro[m.gSel])
    base = Int(AgoraS() / 1800) * 1800
    if lista <> invalid and m.gProg >= 0 and m.gProg < lista.Count()
        p = lista[m.gProg]
        if p.a >= m.gIni + 7200 - 300 then m.gIni = Int(p.a / 1800) * 1800
        if p.b <= m.gIni + 60 then m.gIni = Int(p.a / 1800) * 1800
    end if
    if m.gIni < base - 4 * 3600 then m.gIni = base - 4 * 3600
    if m.gIni > base + 28 * 3600 then m.gIni = base + 28 * 3600
end sub

sub Ini_FocarCanal(c as integer)
    posi = Lista_Pos(c)
    if posi < 0 and m.grupoSel >= 0
        m.grupoSel = -1
        Lista_Filtro()
        posi = Lista_Pos(c)
    end if
    if posi < 0 then posi = 0
    m.gSel = posi
    m.gTempo = AgoraS()
    m.gIni = Int(m.gTempo / 1800) * 1800
    m.gProg = -1
    if m.filtro.Count() > 0 then m.gProg = Guia_ProgEm(Guia_Progs(m.filtro[m.gSel]), m.gTempo)
end sub

sub Ini_MoverCanal(d as integer)
    n = m.filtro.Count()
    if n = 0 then return
    m.gSel = m.gSel + d
    if m.gSel < 0 then m.gSel = 0
    if m.gSel >= n then m.gSel = n - 1
    m.gProg = Guia_ProgEm(Guia_Progs(m.filtro[m.gSel]), m.gTempo)
end sub

sub Ini_MoverProg(d as integer)
    if m.filtro.Count() = 0 then return
    lista = Guia_Progs(m.filtro[m.gSel])
    base = Int(AgoraS() / 1800) * 1800
    alvo = -1
    if lista <> invalid and lista.Count() > 0
        if m.gProg >= 0
            alvo = m.gProg + d
            if alvo < 0 or alvo >= lista.Count() then alvo = -1
        else if d > 0
            for i = 0 to lista.Count() - 1
                if lista[i].a > m.gTempo
                    alvo = i
                    exit for
                end if
            end for
        else
            for i = lista.Count() - 1 to 0 step -1
                if lista[i].b <= m.gTempo
                    alvo = i
                    exit for
                end if
            end for
        end if
    end if
    if alvo >= 0
        p = lista[alvo]
        if p.b <= base - 4 * 3600 or p.a >= base + 30 * 3600 then return
        m.gProg = alvo
        Ini_GarantirVisivel()
        if p.a > m.gIni then m.gTempo = p.a + 1 else m.gTempo = m.gIni + 1
    else
        m.gIni = m.gIni + d * 1800
        Ini_GarantirVisivel()
        m.gTempo = m.gIni + 1
        m.gProg = Guia_ProgEm(lista, m.gTempo)
    end if
end sub

sub Ini_Atualizar()
    n = m.filtro.Count()
    if n = 0 then return
    if m.gIni = 0
        m.gIni = Int(AgoraS() / 1800) * 1800
        m.gTempo = AgoraS()
        if m.gSel >= n then m.gSel = 0
        m.gProg = Guia_ProgEm(Guia_Progs(m.filtro[m.gSel]), m.gTempo)
    end if
    if m.gSel >= n then m.gSel = n - 1
    if m.gSel < m.gTopo then m.gTopo = m.gSel
    if m.gSel >= m.gTopo + 5 then m.gTopo = m.gSel - 4
    if m.gTopo < 0 then m.gTopo = 0
    if Ini_NaGuia() and m.modal = invalid and m.modoVideo = "nada" and m.previaUltimo < 0
        c = m.canal
        if c < 0 then c = Lista_Canal(m.cfg.ultimo)
        if c < 0 then c = m.filtro[m.gSel]
        m.previaUltimo = c
        op = 0
        if c = m.canal then op = m.opcao
        Pl_Tocar(c, op, "previa")
    end if
    if not Ini_NaGuia() then m.previaUltimo = -1
end sub

sub Ini_PintarGuia()
    Ini_Atualizar()
    n = m.filtro.Count()
    agora = AgoraS()
    pps = G_Pps()
    gx = 456.0
    c = -1
    p = invalid
    if n > 0
        if m.gSel >= n then m.gSel = n - 1
        c = m.filtro[m.gSel]
        lista = Guia_Progs(c)
        if lista <> invalid and m.gProg >= 0 and m.gProg < lista.Count() then p = lista[m.gProg]
        if lista <> invalid and p = invalid and m.gProg < 0
            m.gProg = Guia_ProgEm(lista, m.gTempo)
            if m.gProg >= 0 then p = lista[m.gProg]
        end if
    end if
    tocando = m.modoVideo = "previa" and m.canal >= 0 and not m.semSinal
    m.pvBorda.visible = true
    m.pvPainel.visible = not tocando
    Ui_SpinnerVer(m.pvSpin, tocando and m.prontoEm = 0)
    m.pvBadge.visible = tocando and m.canal <> c and m.canal >= 0
    if m.pvBadge.visible
        t = Lista_Numero(m.canal).ToStr() + "  ·  " + m.canais[m.canal].n
        w = Ui_Larg("g22m", t)
        if w > 688 then w = 688
        Ui_CaixaPor(m.pvBadgeCx, 96, 430, w + 40, 42, 21, "0x000000FF", 0.7)
        m.pvBadgeTxt.text = t
    end if
    if not tocando
        pc = m.canal
        if pc < 0 then pc = c
        if pc >= 0
            m.pvLogo.uri = m.canais[pc].l
            m.pvLogo.nome = m.canais[pc].n
        end if
        if m.semSinal then m.pvSemSinal.text = Lg("Sin señal en este canal") else m.pvSemSinal.text = ""
    end if
    tw = 940
    m.inPosterM.visible = false
    if p <> invalid
        poster = ""
        if not p.f
            arte = Arte_De(p.t)
            if arte <> invalid then poster = Str_Of(arte.p)
        end if
        if poster = "" then poster = p.i
        if poster <> ""
            m.inPoster.uri = poster
            m.inPosterM.visible = true
            tw = 690
        end if
    end if
    if c >= 0
        m.inLogo.visible = true
        m.inLogo.uri = m.canais[c].l
        m.inLogo.nome = m.canais[c].n
        m.inCanal.text = Lista_Numero(c).ToStr() + "  ·  " + m.canais[c].n
        m.inCanal.width = tw - 140
    else
        m.inLogo.visible = false
        m.inCanal.text = ""
    end if
    m.inTitulo.width = tw
    m.inMeta.width = tw
    m.inSub.width = tw
    m.inDesc.width = tw
    m.inSino.visible = false
    m.inFut.visible = false
    m.inTrilho.visible = false
    m.inCheio.visible = false
    m.inSub.visible = false
    m.inDesc.visible = false
    if p <> invalid
        m.inTitulo.text = p.t
        dia = Ui_Dia(p.a)
        hf = Ui_Faixa(p.a, p.b)
        if p.a <= agora and p.b > agora
            m.inMeta.text = Tf("{d} · {h} · quedan {n} min", { d: dia, h: hf, n: Int((p.b - agora + 59) / 60) })
        else
            m.inMeta.text = dia + " · " + hf
        end if
        w = Ui_Larg("detmeta", m.inMeta.text)
        if w > tw then w = tw
        aviso = Cfg_AvisoExiste(m.canais[c].k, p.a)
        if aviso
            m.inSino.translation = [900 + w + 16, 223]
            m.inSino.visible = true
        end if
        if p.f
            dx = 18
            if aviso then dx = 60
            m.inFut.translation = [900 + w + dx, 225]
            m.inFut.text = Lg("FÚTBOL")
            m.inFut.visible = true
        end if
        y = 266
        if p.a <= agora and p.b > agora
            Ui_Progresso(m.inTrilho, m.inCheio, 900, y, 420, 6, (agora - p.a) / (p.b - p.a))
            m.inTrilho.visible = true
            y = y + 26
        end if
        linhas = 4
        if p.s <> ""
            m.inSub.text = p.s
            m.inSub.translation = [900, y]
            m.inSub.visible = true
            y = y + 36
            linhas = 3
        end if
        m.inDesc.text = p.d
        m.inDesc.maxLines = linhas
        m.inDesc.translation = [900, y]
        m.inDesc.visible = p.d <> ""
    else if c >= 0
        m.inTitulo.text = m.canais[c].n
        if m.canais[c].e <> "" then m.inMeta.text = Lg("Sin programación en este horario") else m.inMeta.text = Lg("Sin guía para este canal")
    else
        m.inTitulo.text = ""
        m.inMeta.text = ""
    end if
    teclas = []
    if p <> invalid and p.a > agora
        teclas.Push(["OK", Lg("Avisarme")])
    else if c >= 0 and c = m.canal and tocando
        teclas.Push(["OK", Lg("Pantalla completa")])
    else
        teclas.Push(["OK", Lg("Ver")])
    end if
    teclas.Push(["RWFF", Lg("Grupo")])
    teclas.Push(["OPC", Lg("Opciones")])
    Ui_Teclas(m.inTeclas, 1840, 448, teclas)
    m.gChipTxt.text = Lista_GrupoNome(m.grupoSel) + " (" + n.ToStr() + ")"
    for i = 0 to 3
        t = m.gIni + i * 1800
        x = gx + (t - m.gIni) * pps
        m.gHoras[i].tk.translation = [x, 530]
        m.gHoras[i].lb.translation = [x + 8, 534]
        m.gHoras[i].lb.text = Ui_Hora(t)
    end for
    if n = 0
        m.gVazio.visible = true
        if m.grupoSel = -2 then m.gVazio.text = Lg("Aún no tienes favoritos. Agrégalos desde el menú *") else m.gVazio.text = Lg("No hay canales en este grupo")
    else
        m.gVazio.visible = false
    end if
    for i = 0 to 4
        lin = m.gLinhas[i]
        idx = m.gTopo + i
        if idx >= n
            lin.g.visible = false
        else
            lin.g.visible = true
            Ini_PintarLinha(lin, m.filtro[idx], idx = m.gSel, agora, gx, pps)
        end if
    end for
    vis = agora >= m.gIni and agora < m.gIni + 7200 and n > 0
    m.gAgora.visible = vis
    m.gAgoraPt.visible = vis
    if vis
        x = gx + (agora - m.gIni) * pps
        m.gAgora.translation = [x - 1, 564]
        m.gAgoraPt.translation = [x - 6, 558]
    end if
    Guia_Enviar()
    Arte_Enviar()
end sub

sub Ini_PintarLinha(lin as object, c as integer, foco as boolean, agora as integer, gx as float, pps as float)
    k = m.canais[c]
    if foco then lin.cx.blendColor = Hx("22304F") else lin.cx.blendColor = Hx("101829")
    lin.num.text = Lista_Numero(c).ToStr()
    if foco then lin.num.color = "0xFFFFFFFF" else lin.num.color = Hx("6B7790")
    lin.logo.uri = k.l
    lin.logo.nome = k.n
    fav = Cfg_Favorito(k.k)
    lin.estrela.visible = fav
    if fav
        lin.nome.translation = [298, 0]
        lin.nome.width = 128
    else
        lin.nome.translation = [270, 0]
        lin.nome.width = 156
    end if
    lin.nome.text = k.n
    if foco then lin.nome.color = "0xFFFFFFFF" else lin.nome.color = Hx("C9D3E3")
    lin.marca.visible = m.canal = c and m.modoVideo <> "nada"
    lista = Guia_Progs(c)
    usados = 0
    if lista = invalid or lista.Count() = 0
        cel = lin.ps[0]
        cel.g.visible = true
        cel.g.translation = [gx, 0]
        if foco then cor = "0xFFFFFFFF" else cor = Hx("101829")
        Ui_CaixaPor(cel.cx, 0, 0, 1840 - gx, 84, 10, cor, 1)
        cel.sino.visible = false
        cel.ponto.visible = false
        cel.hora.visible = false
        cel.tit.font = Ui_Estilo("body")
        cel.tit.translation = [20, 0]
        cel.tit.height = 84
        cel.tit.vertAlign = "center"
        cel.tit.width = 1300
        if lista = invalid
            cel.tit.text = ""
        else if k.e <> ""
            cel.tit.text = Lg("Sin programación")
        else
            cel.tit.text = Lg("Sin guía")
        end if
        if foco then cel.tit.color = Hx("0B1020") else cel.tit.color = Hx("6B7790")
        usados = 1
    else
        fimJ = m.gIni + 7200
        for j = 0 to lista.Count() - 1
            if usados >= 10 then exit for
            p = lista[j]
            if p.b > m.gIni and p.a < fimJ
                a = p.a
                if a < m.gIni then a = m.gIni
                b = p.b
                if b > fimJ then b = fimJ
                x0 = gx + (a - m.gIni) * pps
                x1 = gx + (b - m.gIni) * pps
                if x1 - x0 >= 6
                    cel = lin.ps[usados]
                    usados = usados + 1
                    cel.g.visible = true
                    w = x1 - x0 - 6
                    cel.g.translation = [x0 + 3, 0]
                    f = foco and j = m.gProg
                    vivo = p.a <= agora and p.b > agora
                    if f
                        cor = "0xFFFFFFFF"
                    else if vivo
                        cor = Hx("1A2540")
                    else
                        cor = Hx("121B30")
                    end if
                    Ui_CaixaPor(cel.cx, 0, 0, w, 84, 10, cor, 1)
                    cel.tit.height = 0
                    cel.tit.vertAlign = "top"
                    tx = 16
                    tw = w - 28
                    temSino = Cfg_AvisoExiste(k.k, p.a) and tw > 60
                    cel.sino.visible = temSino
                    if temSino
                        cel.sino.translation = [tx, 16]
                        if f then cel.sino.blendColor = Hx("1A3366") else cel.sino.blendColor = Hx("7CC4FF")
                        tx = tx + 32
                        tw = tw - 32
                    end if
                    cel.tit.visible = w > 40
                    cel.tit.translation = [tx, 14]
                    cel.tit.width = tw
                    cel.tit.text = p.t
                    if f then cel.tit.color = Hx("0B1020") else cel.tit.color = "0xFFFFFFFF"
                    cel.hora.visible = w > 150
                    if cel.hora.visible
                        cel.hora.translation = [16, 48]
                        cel.hora.width = w - 28
                        cel.hora.text = Ui_Faixa(p.a, p.b)
                        if f then cel.hora.color = Hx("3A4660") else cel.hora.color = Hx("6B7790")
                    end if
                    cel.ponto.visible = p.f and w > 30
                    if cel.ponto.visible then cel.ponto.translation = [w - 14, 10]
                end if
            end if
        end for
    end if
    for j = usados to 9
        lin.ps[j].g.visible = false
    end for
end sub

sub Ini_SairDaGuia()
    Pl_Parar()
    m.previaUltimo = -1
    if Ini_NFil() > 0
        m.zona = "fileiras"
        m.filFoco = Ini_NFil() - 1
    else
        m.zona = "topo"
    end if
end sub

sub Ini_EntrarNaGuia()
    c = m.canal
    if c < 0 then c = Lista_Canal(m.cfg.ultimo)
    m.zona = "guia"
    if m.filtro.Count() = 0 then return
    if c >= 0
        Ini_FocarCanal(c)
        return
    end if
    if m.gSel >= m.filtro.Count() then m.gSel = 0
    m.gTempo = AgoraS()
    m.gIni = Int(m.gTempo / 1800) * 1800
    m.gProg = Guia_ProgEm(Guia_Progs(m.filtro[m.gSel]), m.gTempo)
end sub

sub Ini_Cartao(c as object)
    if c.tipo = "f" and c.a > AgoraS()
        Aviso_Alternar(c.canal, c.a, c.b, c.t)
        return
    end if
    Pl_Ir(c.canal, 0)
end sub

sub Ini_Ir(guia as boolean)
    m.tela = "inicio"
    m.listaAberta = false
    m.barraAte = 0
    if m.recCartoes = invalid then Rec_Montar()
    if guia or Ini_NFil() = 0
        m.zona = "guia"
        if m.canal >= 0 then Ini_FocarCanal(m.canal)
        if m.canal >= 0 and m.modoVideo <> "nada" and not m.semSinal
            m.modoVideo = "previa"
            Pl_Janela()
        else
            Pl_Parar()
        end if
    else
        m.zona = "fileiras"
        Pl_Parar()
    end if
    App_Pintar()
end sub

function Ini_Tecla(k as string) as boolean
    if m.canais.Count() = 0
        if k = "back"
            Sair_Abrir()
        else if k = "OK" or k = "up"
            Aj_Ir()
        end if
        return true
    end if
    if m.zona = "fileiras" and Ini_NFil() = 0 then m.zona = "guia"
    if m.zona = "topo"
        if k = "down"
            if Ini_NFil() > 0
                m.zona = "fileiras"
                m.filFoco = 0
            else
                Ini_EntrarNaGuia()
            end if
        else if k = "OK"
            Aj_Ir()
            return true
        else if k = "back"
            Sair_Abrir()
        end if
        App_Pintar()
        return true
    end if
    if m.zona = "fileiras"
        fs = Ini_Fileiras()
        f = fs[m.filFoco]
        cs = Ini_Cartoes(f)
        n = cs.Count()
        if k = "left" and m.filSel[f] > 0
            m.filSel[f] = m.filSel[f] - 1
        else if k = "right" and m.filSel[f] < n - 1
            m.filSel[f] = m.filSel[f] + 1
        else if k = "up"
            if m.filFoco > 0 then m.filFoco = m.filFoco - 1 else m.zona = "topo"
        else if k = "down"
            if m.filFoco < fs.Count() - 1 then m.filFoco = m.filFoco + 1 else Ini_EntrarNaGuia()
        else if k = "OK" and n > 0
            Ini_Cartao(cs[m.filSel[f]])
            return true
        else if k = "options" and n > 0
            Menu_Cartao(cs[m.filSel[f]])
            return true
        else if k = "back"
            Sair_Abrir()
        end if
        App_Pintar()
        return true
    end if
    n = m.filtro.Count()
    p = invalid
    if n > 0
        lista = Guia_Progs(m.filtro[m.gSel])
        if lista <> invalid and m.gProg >= 0 and m.gProg < lista.Count() then p = lista[m.gProg]
    end if
    if k = "up"
        if m.gSel > 0 then Ini_MoverCanal(-1) else Ini_SairDaGuia()
    else if k = "down"
        Ini_MoverCanal(1)
    else if k = "left"
        Ini_MoverProg(-1)
    else if k = "right"
        Ini_MoverProg(1)
    else if k = "rewind" or k = "fastforward"
        d = 1
        if k = "rewind" then d = -1
        Lista_MudarGrupo(d)
        m.gSel = 0
        m.gTopo = 0
        m.gProg = -1
        if m.filtro.Count() > 0 then m.gProg = Guia_ProgEm(Guia_Progs(m.filtro[0]), m.gTempo)
    else if k = "OK" and n > 0
        c = m.filtro[m.gSel]
        if p <> invalid and p.a > AgoraS()
            Aviso_Alternar(c, p.a, p.b, p.t)
        else if c = m.canal and m.modoVideo = "previa" and not m.semSinal
            Pl_Ir(c, m.opcao)
            return true
        else
            m.previaUltimo = c
            Pl_Tocar(c, 0, "previa")
        end if
    else if k = "play" and n > 0
        c = m.filtro[m.gSel]
        op = 0
        if c = m.canal then op = m.opcao
        Pl_Ir(c, op)
        return true
    else if k = "options" and n > 0
        Menu_Guia(m.filtro[m.gSel], p)
        return true
    else if k = "replay"
        Pl_Anterior()
        return true
    else if k = "back"
        if Ini_NFil() > 0 then Ini_SairDaGuia() else Sair_Abrir()
    end if
    App_Pintar()
    return true
end function
