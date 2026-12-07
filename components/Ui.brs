function Hx(hex as string) as string
    return "0x" + hex + "FF"
end function

function Ui_Fonte(peso as string, tam as integer) as object
    if m.fontes = invalid then m.fontes = {}
    k = peso + tam.ToStr()
    f = m.fontes[k]
    if f = invalid
        f = CreateObject("roSGNode", "Font")
        if peso = "B"
            f.uri = "pkg:/fonts/InterDisplay-Bold.ttf"
        else if peso = "M"
            f.uri = "pkg:/fonts/InterDisplay-Medium.ttf"
        else
            f.uri = "pkg:/fonts/InterDisplay-Regular.ttf"
        end if
        f.size = tam
        m.fontes[k] = f
    end if
    return f
end function

function Ui_Estilo(e as string) as object
    if m.estilos = invalid
        m.estilos = { headline: ["M", 38], body: ["M", 25], callout: ["M", 28], caption: ["R", 22], caption2: ["R", 21], titulo3: ["B", 48], row: ["B", 33], cwtitulo: ["M", 28], cwmeta: ["R", 23], badge: ["M", 20], detmeta: ["R", 25], detsin: ["R", 28], plrtitulo: ["B", 56], plrcorpo: ["R", 32], g20b: ["B", 20], g22m: ["M", 22], g23b: ["B", 23], g28b: ["B", 28] }
    end if
    d = m.estilos[e]
    if d = invalid then d = ["R", 22]
    return Ui_Fonte(d[0], d[1])
end function

function Ui_Altura(e as string) as float
    if m.estilos = invalid then Ui_Estilo(e)
    d = m.estilos[e]
    if d = invalid then return 28
    return d[1] * 1.25
end function

function Ui_Rect(pai as object, x as float, y as float, w as float, h as float, cor as string, a = 1.0 as float) as object
    r = pai.createChild("Rectangle")
    r.translation = [x, y]
    r.width = w
    r.height = h
    r.color = cor
    r.opacity = a
    return r
end function

function Ui_Raio(raio as float, h as float, w as float) as integer
    lim = h / 2
    if w / 2 < lim then lim = w / 2
    if raio > lim then raio = lim
    melhor = 0
    for each r in [2, 3, 5, 7, 8, 10, 11, 13, 14, 15, 17, 18, 20, 21, 23, 24, 26, 30, 38, 40]
        if r <= raio + 0.6 then melhor = r
    end for
    return melhor
end function

function Ui_Caixa(pai as object, x as float, y as float, w as float, h as float, raio as float, cor as string, a = 1.0 as float) as object
    p = pai.createChild("Poster")
    Ui_CaixaPor(p, x, y, w, h, raio, cor, a)
    return p
end function

sub Ui_CaixaPor(p as object, x as float, y as float, w as float, h as float, raio as float, cor as string, a = 1.0 as float)
    r = Ui_Raio(raio, h, w)
    if r < 2 then r = 2
    p.uri = "pkg:/images/r" + r.ToStr() + ".9.png"
    p.translation = [x, y]
    p.width = w
    p.height = h
    p.blendColor = cor
    p.opacity = a
end sub

function Ui_Anel(pai as object, raio as float) as object
    p = pai.createChild("Poster")
    p.blendColor = "0xFFFFFFFF"
    p.visible = false
    melhor = 10
    for each r in [10, 13, 15, 17, 26, 40]
        if r <= raio + 1 then melhor = r
    end for
    p.uri = "pkg:/images/ring" + melhor.ToStr() + ".9.png"
    return p
end function

sub Ui_AnelEm(p as object, x as float, y as float, w as float, h as float)
    p.translation = [x - 4, y - 4]
    p.width = w + 8
    p.height = h + 8
    p.visible = true
end sub

function Ui_Txt(pai as object, e as string, x as float, y as float, w as float, cor as string, alinha = "left" as string) as object
    l = pai.createChild("Label")
    l.font = Ui_Estilo(e)
    l.translation = [x, y]
    if w > 0 then l.width = w
    l.color = cor
    l.horizAlign = alinha
    l.wrap = false
    return l
end function

function Ui_Bloco(pai as object, e as string, x as float, y as float, w as float, linhas as integer, entre as float, cor as string) as object
    l = pai.createChild("Label")
    l.font = Ui_Estilo(e)
    l.translation = [x, y]
    l.width = w
    l.color = cor
    l.wrap = true
    l.maxLines = linhas
    alt = Ui_Altura(e)
    l.lineSpacing = entre - alt * 0.8
    if l.lineSpacing < 0 then l.lineSpacing = 0
    return l
end function

function Ui_Larg(e as string, s as string) as float
    if s = "" then return 0
    if m.medidor = invalid
        m.medidor = CreateObject("roSGNode", "Label")
        m.medidor.wrap = false
    end if
    m.medidor.font = Ui_Estilo(e)
    m.medidor.text = s
    return m.medidor.boundingRect().width
end function

function Ui_Img(pai as object, x as float, y as float, w as float, h as float, modo = "scaleToZoom" as string) as object
    p = pai.createChild("Poster")
    p.translation = [x, y]
    p.width = w
    p.height = h
    p.loadDisplayMode = modo
    p.loadWidth = Int(w)
    p.loadHeight = Int(h)
    return p
end function

function Ui_Logo(pai as object, x as float, y as float, w as float, h as float) as object
    l = pai.createChild("Logo")
    l.translation = [x, y]
    l.w = w
    l.h = h
    return l
end function

function Ui_Icone(pai as object, nome as string, x as float, y as float, lado as float, cor as string, a = 1.0 as float) as object
    p = pai.createChild("Poster")
    p.uri = "pkg:/images/ic_" + nome + ".png"
    p.translation = [x, y]
    p.width = lado
    p.height = lado
    p.blendColor = cor
    p.opacity = a
    return p
end function

function Ui_Mascara(pai as object, x as float, y as float, w as float, h as float, uri as string) as object
    g = pai.createChild("MaskGroup")
    g.translation = [x, y]
    g.maskUri = uri
    if LCase(CreateObject("roDeviceInfo").GetGraphicsPlatform()) = "directfb" then g.maskUri = ""
    k = 1.0
    res = CreateObject("roDeviceInfo").GetUIResolution()
    if type(res) = "roAssociativeArray" and res.width <> invalid and res.width > 0 and res.width < 1920 then k = res.width / 1920.0
    g.maskSize = [Int(w * k + 0.5), Int(h * k + 0.5)]
    return g
end function

function Ui_Veu(pai as object, x as float, y as float, w as float, h as float, a as float, lateral = false as boolean) as object
    p = pai.createChild("Poster")
    if lateral then p.uri = "pkg:/images/veu_l.png" else p.uri = "pkg:/images/veu_b.png"
    p.translation = [x, y]
    p.width = w
    p.height = h
    p.opacity = a
    return p
end function

function Ui_Spinner(pai as object, cx as float, cy as float, raio as float) as object
    g = pai.createChild("Group")
    p = g.createChild("Poster")
    p.id = "sp" + Rnd(1000000).ToStr()
    p.uri = "pkg:/images/spinner.png"
    p.width = raio * 2
    p.height = raio * 2
    p.translation = [cx - raio, cy - raio]
    p.scaleRotateCenter = [raio, raio]
    an = g.createChild("Animation")
    an.duration = 1.0
    an.repeat = true
    an.easeFunction = "linear"
    it = an.createChild("FloatFieldInterpolator")
    it.key = [0.0, 1.0]
    it.keyValue = [0.0, -6.2831853]
    it.fieldToInterp = p.id + ".rotation"
    g.visible = false
    g.addFields({ anim: an })
    return g
end function

sub Ui_SpinnerVer(g as object, ver as boolean)
    if g = invalid then return
    if g.visible = ver then return
    g.visible = ver
    if ver then g.anim.control = "start" else g.anim.control = "stop"
end sub

function Ui_TeclaRotulo(tipo as string) as string
    if tipo = "OK" then return "OK"
    if tipo = "OPC" then return "*"
    if tipo = "RWFF" then return "◀◀  ▶▶"
    if tipo = "LR" then return "◀ ▶"
    if tipo = "UD" then return "▲ ▼"
    if tipo = "BACK" then return "↩"
    if tipo = "PLAY" then return "▶❙❙"
    if tipo = "REPLAY" then return "↺"
    return tipo
end function

sub Ui_Teclas(g as object, xDir as float, y as float, lista as object, a = 0.9 as float)
    partes = [Str(xDir), Str(y)]
    for each it in lista
        partes.Push(it[0] + "=" + it[1])
    end for
    sig = partes.Join("|")
    if g.hasField("sigteclas")
        if g.sigteclas = sig then return
    else
        g.addFields({ sigteclas: "" })
    end if
    g.sigteclas = sig
    g.removeChildrenIndex(g.getChildCount(), 0)
    larg = []
    total = 0
    for i = 0 to lista.Count() - 1
        t = Ui_TeclaRotulo(lista[i][0])
        wk = Ui_Larg("badge", t) + 24
        wr = 0
        if lista[i][1] <> "" then wr = 12 + Ui_Larg("caption", lista[i][1])
        larg.Push([wk, wr])
        total = total + wk + wr
        if i > 0 then total = total + 36
    end for
    x = xDir - total
    for i = 0 to lista.Count() - 1
        t = Ui_TeclaRotulo(lista[i][0])
        Ui_Caixa(g, x, y, larg[i][0], 34, 10, "0xFFFFFFFF", 0.92 * a)
        l = Ui_Txt(g, "badge", x, y, larg[i][0], "0x0B1020FF", "center")
        l.height = 34
        l.vertAlign = "center"
        l.text = t
        if lista[i][1] <> ""
            r = Ui_Txt(g, "caption", x + larg[i][0] + 12, y, 0, Hx("A9B4C8"))
            r.height = 34
            r.vertAlign = "center"
            r.text = lista[i][1]
        end if
        x = x + larg[i][0] + larg[i][1] + 36
    end for
    g.opacity = a / 0.9
end sub

function Ui_Hora(t as integer) as string
    dt = CreateObject("roDateTime")
    dt.FromSeconds(t)
    dt.ToLocalTime()
    h = dt.GetHours()
    mi = dt.GetMinutes()
    ms = mi.ToStr()
    if mi < 10 then ms = "0" + ms
    if m.cfg <> invalid and m.cfg.h12
        hh = h mod 12
        if hh = 0 then hh = 12
        if h < 12 then return hh.ToStr() + ":" + ms + " a. m."
        return hh.ToStr() + ":" + ms + " p. m."
    end if
    hs = h.ToStr()
    if h < 10 then hs = "0" + hs
    return hs + ":" + ms
end function

function Ui_Faixa(a as integer, b as integer) as string
    return Ui_Hora(a) + " – " + Ui_Hora(b)
end function

function Ui_DiaSemana(i as integer) as string
    d = ["Domingo", "Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sábado"]
    return Lg(d[i])
end function

function Ui_Local(t as integer) as object
    dt = CreateObject("roDateTime")
    dt.FromSeconds(t)
    dt.ToLocalTime()
    return dt
end function

function Ui_Dia(t as integer) as string
    a = Ui_Local(t)
    b = Ui_Local(AgoraS())
    if a.GetYear() = b.GetYear() and a.GetMonth() = b.GetMonth() and a.GetDayOfMonth() = b.GetDayOfMonth() then return Lg("Hoy")
    c = Ui_Local(AgoraS() + 86400)
    if a.GetYear() = c.GetYear() and a.GetMonth() = c.GetMonth() and a.GetDayOfMonth() = c.GetDayOfMonth() then return Lg("Mañana")
    return Ui_DiaSemana(a.GetDayOfWeek())
end function

sub Ui_Progresso(trilho as object, cheio as object, x as float, y as float, w as float, h as float, frac as float)
    if frac < 0 then frac = 0
    if frac > 1 then frac = 1
    Ui_CaixaPor(trilho, x, y, w, h, h / 2, "0xFFFFFFFF", 0.18)
    fw = w * frac
    if fw < h then fw = h
    Ui_CaixaPor(cheio, x, y, fw, h, h / 2, Hx("7CC4FF"), 1.0)
    cheio.visible = frac > 0
end sub

function Ui_Iniciais(nome as string) as string
    out = ""
    novo = true
    for i = 1 to Len(nome)
        c = Mid(nome, i, 1)
        if Instr(1, " -_.|:", c) > 0
            novo = true
        else
            if novo and Len(out) < 3
                a = Asc(c)
                if (a >= 48 and a <= 57) or (a >= 65 and a <= 90) or (a >= 97 and a <= 122) then out = out + UCase(c)
            end if
            novo = false
        end if
    end for
    return out
end function
