sub Ov_Construir()
    g = m.gOver
    m.toastG = g.createChild("Group")
    m.toastCx = Ui_Caixa(m.toastG, 0, 48, 200, 60, 30, Hx("0E1628"), 0.94)
    m.toastTx = Ui_Txt(m.toastG, "body", 0, 48, 1920, "0xFFFFFFFF", "center")
    m.toastTx.height = 60
    m.toastTx.vertAlign = "center"
    m.toastG.visible = false
    m.toastAte = 0
    m.avG = g.createChild("Group")
    Ui_Caixa(m.avG, 1240, 760, 620, 250, 20, Hx("0E1628"), 0.97)
    Ui_Rect(m.avG, 1240, 780, 8, 210, Hx("3D8BFF"))
    m.avKick = Ui_Txt(m.avG, "g22m", 1276, 788, 560, Hx("7CC4FF"))
    m.avTit = Ui_Txt(m.avG, "g28b", 1276, 826, 548, "0xFFFFFFFF")
    m.avLogo = Ui_Logo(m.avG, 1276, 876, 80, 48)
    m.avCanal = Ui_Txt(m.avG, "caption", 1372, 888, 450, Hx("A9B4C8"))
    m.avTeclas = m.avG.createChild("Group")
    m.avG.visible = false
    m.aviso = invalid
    m.sairG = g.createChild("Group")
    Ui_Rect(m.sairG, 0, 0, 1920, 1080, "0x000000FF", 0.6)
    Ui_Caixa(m.sairG, 610, 360, 700, 300, 24, Hx("111A2E"))
    mk = m.sairG.createChild("Poster")
    mk.uri = "pkg:/images/tv_logo.png"
    mk.translation = [650, 400]
    mk.width = 72
    mk.height = 72
    m.sairTit = Ui_Txt(m.sairG, "headline", 746, 412, 540, "0xFFFFFFFF")
    m.sairBtns = []
    for i = 0 to 1
        cx = Ui_Caixa(m.sairG, 650 + i * 320, 540, 300, 76, 38, Hx("22304F"))
        tx = Ui_Txt(m.sairG, "body", 650 + i * 320, 540, 300, "0xFFFFFFFF", "center")
        tx.height = 76
        tx.vertAlign = "center"
        m.sairBtns.Push({ cx: cx, tx: tx })
    end for
    m.sairG.visible = false
    m.sair = false
    m.sairFoco = 1
    m.menuG = g.createChild("Group")
    m.menuVeu = Ui_Veu(m.menuG, 1100, 0, 820, 1080, 0.0, true)
    m.menuFundo = Ui_Rect(m.menuG, 0, 0, 1920, 1080, "0x000000FF", 0.45)
    m.menuCx = Ui_Caixa(m.menuG, 1280, 300, 580, 400, 24, Hx("111A2E"), 0.98)
    m.menuTit = Ui_Txt(m.menuG, "g22m", 1320, 330, 500, Hx("6B7790"))
    m.menuItens = []
    for i = 0 to 7
        cx = Ui_Caixa(m.menuG, 1300, 0, 540, 72, 36, "0xFFFFFFFF")
        tx = Ui_Txt(m.menuG, "body", 1336, 0, 480, "0xFFFFFFFF")
        tx.height = 72
        tx.vertAlign = "center"
        m.menuItens.Push({ cx: cx, tx: tx })
    end for
    m.menuG.visible = false
    m.menu = invalid
end sub

sub Toast(s as string)
    m.toastTx.text = s
    w = Ui_Larg("body", s) + 56
    Ui_CaixaPor(m.toastCx, 960 - w / 2, 48, w, 60, 30, Hx("0E1628"), 0.94)
    m.toastG.visible = true
    m.toastG.opacity = 1
    m.toastAte = Pl_Ms() + 2600
end sub

sub Ov_Tique()
    agora = Pl_Ms()
    if m.toastG.visible
        resta = m.toastAte - agora
        if resta <= 0
            m.toastG.visible = false
        else if resta < 300
            m.toastG.opacity = resta / 300.0
        end if
    end if
    if m.aviso <> invalid and agora > m.avisoAte
        m.aviso = invalid
        m.avG.visible = false
    end if
end sub

sub Aviso_Alternar(c as integer, ini as integer, fim as integer, titulo as string)
    if c < 0 then return
    if ini <= AgoraS()
        Toast(Lg("Este programa ya empezó"))
        return
    end if
    on = Cfg_AvisoAlternar(m.canais[c].k, m.canais[c].n, titulo, ini, fim)
    if on then Toast(Lg("Te avisaré cuando empiece")) else Toast(Lg("Aviso eliminado"))
    App_Pintar()
end sub

sub Aviso_Vigiar()
    agora = AgoraS()
    mudou = false
    for each a in m.avisos
        if not Bool_Of(a.d, false) and ToInt(a.a, 0) - 60 <= agora
            fim = ToInt(a.b, 0)
            if fim = 0 or fim >= agora
                m.aviso = a
                m.avisoAte = Pl_Ms() + 30000
                Aviso_Pintar()
            end if
            a.d = true
            mudou = true
            exit for
        end if
    end for
    if mudou then Cfg_Gravar("avisos", m.avisos)
    if m.avisosLimpos = invalid or agora - m.avisosLimpos > 600
        m.avisosLimpos = agora
        Cfg_AvisosLimpar(agora)
    end if
end sub

sub Aviso_Pintar()
    a = m.aviso
    m.avG.visible = true
    m.avKick.text = Lg("Está por empezar")
    m.avTit.text = Str_Of(a.t)
    c = Lista_Canal(Str_Of(a.k))
    m.avLogo.visible = c >= 0
    if c >= 0
        m.avLogo.uri = m.canais[c].l
        m.avLogo.nome = Str_Of(a.c)
    end if
    m.avCanal.text = Str_Of(a.c)
    Ui_Teclas(m.avTeclas, 1824, 948, [["OK", Lg("Ver ahora")], ["BACK", Lg("Cerrar")]])
end sub

function Aviso_Tecla(k as string) as boolean
    if m.aviso = invalid then return false
    if k = "OK"
        c = Lista_Canal(Str_Of(m.aviso.k))
        m.aviso = invalid
        m.avG.visible = false
        if c >= 0 then Pl_Ir(c, 0)
        return true
    end if
    if k = "back"
        m.aviso = invalid
        m.avG.visible = false
        return true
    end if
    return false
end function

sub Sair_Abrir()
    m.sair = true
    m.sairFoco = 1
    Sair_Pintar()
end sub

sub Sair_Pintar()
    m.sairG.visible = m.sair
    if not m.sair then return
    m.sairTit.text = Lg("¿Salir de TV?")
    rot = [Lg("Salir"), Lg("Cancelar")]
    for i = 0 to 1
        f = m.sairFoco = i
        if f then m.sairBtns[i].cx.blendColor = "0xFFFFFFFF" else m.sairBtns[i].cx.blendColor = Hx("22304F")
        if f then m.sairBtns[i].tx.color = Hx("0B1020") else m.sairBtns[i].tx.color = "0xFFFFFFFF"
        m.sairBtns[i].tx.text = rot[i]
    end for
end sub

function Sair_Tecla(k as string) as boolean
    if k = "left" or k = "right"
        m.sairFoco = 1 - m.sairFoco
    else if k = "OK"
        if m.sairFoco = 0
            Pl_Parar()
            m.top.sair = true
        end if
        m.sair = false
    else if k = "back"
        m.sair = false
    end if
    Sair_Pintar()
    return true
end function

sub Menu_Abrir(titulo as string, itens as object)
    if itens.Count() = 0 then return
    m.menu = { titulo: titulo, itens: itens, sel: 0 }
    Menu_Pintar()
end sub

sub Menu_Pintar()
    if m.menu = invalid
        m.menuG.visible = false
        return
    end if
    m.menuG.visible = true
    n = m.menu.itens.Count()
    if n > 8 then n = 8
    h = 92 + n * 80 + 20
    y0 = (1080 - h) / 2
    Ui_CaixaPor(m.menuCx, 1280, y0, 580, h, 24, Hx("111A2E"), 0.98)
    m.menuTit.translation = [1320, y0 + 30]
    m.menuTit.text = m.menu.titulo
    for i = 0 to 7
        it = m.menuItens[i]
        if i < n
            y = y0 + 92 + i * 80
            f = i = m.menu.sel
            it.cx.visible = f
            Ui_CaixaPor(it.cx, 1300, y, 540, 72, 36, "0xFFFFFFFF", 1)
            it.tx.visible = true
            it.tx.translation = [1336, y]
            it.tx.text = m.menu.itens[i].t
            if f then it.tx.color = Hx("0B1020") else it.tx.color = "0xFFFFFFFF"
        else
            it.cx.visible = false
            it.tx.visible = false
        end if
    end for
end sub

function Menu_Tecla(k as string) as boolean
    n = m.menu.itens.Count()
    if k = "up"
        if m.menu.sel > 0 then m.menu.sel = m.menu.sel - 1 else m.menu.sel = n - 1
    else if k = "down"
        if m.menu.sel < n - 1 then m.menu.sel = m.menu.sel + 1 else m.menu.sel = 0
    else if k = "OK"
        it = m.menu.itens[m.menu.sel]
        m.menu = invalid
        Menu_Pintar()
        Menu_Executar(it)
        App_Pintar()
        return true
    else if k = "back" or k = "options"
        m.menu = invalid
    end if
    Menu_Pintar()
    return true
end function

sub Menu_Executar(it as object)
    a = it.a
    c = ToInt(it.c, -1)
    if a = "fav"
        Pl_AlternarFavorito(c)
        if m.tela = "inicio" and m.filtro.Count() > 0
            if m.gSel >= m.filtro.Count() then m.gSel = m.filtro.Count() - 1
            m.gProg = Guia_ProgEm(Guia_Progs(m.filtro[m.gSel]), m.gTempo)
        end if
        if m.listaAberta and m.listaSel >= m.filtro.Count() then m.listaSel = m.filtro.Count() - 1
    else if a = "aviso"
        Aviso_Alternar(c, it.ini, it.fim, it.titulo)
    else if a = "ver"
        Pl_Ir(c, 0)
    else if a = "lista"
        if m.tela <> "player" then Pl_Ir(c, 0)
        Pl_AbrirLista()
    else if a = "guia"
        Ini_Ir(true)
    else if a = "anterior"
        Pl_Anterior()
    else if a = "info"
        m.barraInfo = not m.barraInfo
        m.barraAte = Pl_Ms() + 10000
    end if
end sub

function Menu_ItemFav(c as integer) as object
    if Cfg_Favorito(m.canais[c].k) then t = Lg("Quitar de favoritos") else t = Lg("Agregar a favoritos")
    return { t: t, a: "fav", c: c }
end function

function Menu_ItemAviso(c as integer, p as object) as dynamic
    if p = invalid or p.a <= AgoraS() then return invalid
    if Cfg_AvisoExiste(m.canais[c].k, p.a) then t = Lg("Quitar aviso") else t = Lg("Avisarme")
    return { t: t, a: "aviso", c: c, ini: p.a, fim: p.b, titulo: p.t }
end function

sub Menu_Guia(c as integer, p as dynamic)
    itens = [{ t: Lg("Pantalla completa"), a: "ver", c: c }, Menu_ItemFav(c)]
    av = Menu_ItemAviso(c, p)
    if av <> invalid then itens.Push(av)
    itens.Push({ t: Lg("Lista de canales"), a: "lista", c: c })
    Menu_Abrir(m.canais[c].n, itens)
end sub

sub Menu_Player()
    if m.canal < 0 then return
    itens = [Menu_ItemFav(m.canal)]
    pr = Pl_BarraProg()
    if pr >= 0
        lista = Guia_Progs(m.canal)
        av = Menu_ItemAviso(m.canal, lista[pr])
        if av <> invalid then itens.Push(av)
        itens.Push({ t: Lg("Descripción"), a: "info", c: m.canal })
    end if
    itens.Push({ t: Lg("Lista de canales"), a: "lista", c: m.canal })
    itens.Push({ t: Lg("Ir a la guía"), a: "guia", c: m.canal })
    itens.Push({ t: Lg("Canal anterior"), a: "anterior", c: m.canal })
    Menu_Abrir(m.canais[m.canal].n, itens)
end sub

sub Menu_Lista(c as integer)
    Menu_Abrir(m.canais[c].n, [Menu_ItemFav(c)])
end sub

sub Menu_Cartao(cd as object)
    itens = [{ t: Lg("Ver"), a: "ver", c: cd.canal }]
    if cd.tipo = "f"
        av = Menu_ItemAviso(cd.canal, { a: cd.a, b: cd.b, t: cd.t })
        if av <> invalid then itens.Push(av)
    end if
    itens.Push(Menu_ItemFav(cd.canal))
    Menu_Abrir(cd.cn, itens)
end sub
