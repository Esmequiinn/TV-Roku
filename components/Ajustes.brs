sub Aj_Construir()
    b = m.gBoas
    marca = b.createChild("Poster")
    marca.uri = "pkg:/images/tv_logo.png"
    marca.translation = [880, 170]
    marca.width = 160
    marca.height = 160
    m.bTit = Ui_Txt(b, "plrtitulo", 0, 380, 1920, "0xFFFFFFFF", "center")
    m.bTxt = Ui_Bloco(b, "detsin", 560, 470, 800, 3, 40, Hx("A9B4C8"))
    m.bBtns = []
    for i = 0 to 1
        cx = Ui_Caixa(b, 700, 640 + i * 100, 520, 80, 40, Hx("1A2540"))
        tx = Ui_Txt(b, "cwtitulo", 700, 640 + i * 100, 520, "0xFFFFFFFF", "center")
        tx.height = 80
        tx.vertAlign = "center"
        m.bBtns.Push({ cx: cx, tx: tx })
    end for
    m.boasFoco = 0
    a = m.gAjustes
    marca2 = a.createChild("Poster")
    marca2.uri = "pkg:/images/tv_logo.png"
    marca2.translation = [80, 40]
    marca2.width = 64
    marca2.height = 64
    m.ajTit = Ui_Txt(a, "titulo3", 168, 44, 800, "0xFFFFFFFF")
    m.ajLinhas = []
    icones = ["list_video", "calendar", "key_round", "languages", "clock", "rotate_cw", "delete"]
    for i = 0 to 6
        y = 160 + i * 104
        cx = Ui_Caixa(a, 80, y, 900, 92, 15, Hx("111A2E"))
        ic = Ui_Icone(a, icones[i], 108, y + 30, 32, Hx("BFD1EB"))
        rot = Ui_Txt(a, "cwtitulo", 164, y + 12, 790, "0xFFFFFFFF")
        val = Ui_Txt(a, "caption", 164, y + 52, 790, Hx("A9B4C8"))
        m.ajLinhas.Push({ cx: cx, ic: ic, rot: rot, val: val })
    end for
    Ui_Caixa(a, 1040, 160, 800, 400, 24, Hx("111A2E"))
    m.ajEstado = Ui_Txt(a, "g22m", 1080, 196, 700, Hx("6B7790"))
    Ui_Icone(a, "tv_minimal_play", 1080, 248, 30, Hx("7CC4FF"))
    m.ajL1 = Ui_Txt(a, "cwtitulo", 1128, 246, 680, "0xFFFFFFFF")
    Ui_Icone(a, "calendar", 1080, 312, 30, Hx("7CC4FF"))
    m.ajL2 = Ui_Txt(a, "cwtitulo", 1128, 310, 680, "0xFFFFFFFF")
    m.ajL3 = Ui_Txt(a, "caption", 1128, 374, 680, Hx("A9B4C8"))
    m.ajVer = Ui_Txt(a, "caption", 1080, 504, 700, Hx("6B7790"))
    m.ajTeclas = a.createChild("Group")
    m.ajSel = 0
end sub

function Aj_Idioma(i as string) as string
    if i = "en" then return "English"
    if i = "pt" then return "Português"
    return "Español"
end function

sub Aj_IdiomaCiclar()
    if m.cfg.idioma = "es"
        m.cfg.idioma = "en"
    else if m.cfg.idioma = "en"
        m.cfg.idioma = "pt"
    else
        m.cfg.idioma = "es"
    end if
    Cfg_Salvar()
    Tx_Carregar()
    m.filSig = ""
end sub

sub Boas_Pintar()
    m.bTit.text = Lg("Te damos la bienvenida a TV")
    m.bTxt.text = Lg("Para empezar, agrega la dirección de tu lista de canales (M3U). Puedes escribirla con el control, con un teclado o desde tu teléfono.")
    rot = [Lg("Agregar lista de canales"), Lg("Idioma") + ": " + Aj_Idioma(m.cfg.idioma)]
    for i = 0 to 1
        f = m.boasFoco = i
        if f then cor = "0xFFFFFFFF" else cor = Hx("1A2540")
        m.bBtns[i].cx.blendColor = cor
        m.bBtns[i].tx.text = rot[i]
        if f then m.bBtns[i].tx.color = Hx("0B1020") else m.bBtns[i].tx.color = "0xFFFFFFFF"
    end for
end sub

function Boas_Tecla(k as string) as boolean
    if k = "up" or k = "down" or k = "left" or k = "right"
        m.boasFoco = 1 - m.boasFoco
    else if k = "OK"
        if m.boasFoco = 0
            Modal_Abrir(0)
            return true
        end if
        Aj_IdiomaCiclar()
    else if k = "back"
        Sair_Abrir()
        return true
    end if
    App_Pintar()
    return true
end function

sub Aj_Ir()
    m.tela = "ajustes"
    m.ajSel = 0
    Pl_Parar()
    App_Pintar()
end sub

function Aj_Rotulo(i as integer) as string
    r = ["Lista de canales (M3U)", "Guía de programación (EPG)", "Clave de TMDB", "Idioma", "Formato de hora", "Actualizar lista y guía ahora", "Borrar vistos recientemente"]
    return Lg(r[i])
end function

function Aj_Valor(i as integer) as string
    if i = 0
        if m.cfg.lista <> "" then return m.cfg.lista
        return Lg("Sin configurar")
    else if i = 1
        if m.cfg.epg <> "" then return m.cfg.epg
        return Lg("Automática (la de tu lista)")
    else if i = 2
        n = Len(m.cfg.tmdb)
        if n = 0 then return Lg("Sin configurar")
        if n > 4 then return "••••" + Right(m.cfg.tmdb, 4)
        return "••••" + m.cfg.tmdb
    else if i = 3
        return Aj_Idioma(m.cfg.idioma)
    else if i = 4
        if m.cfg.h12 then return Lg("12 horas (8:30 p. m.)")
        return Lg("24 horas (20:30)")
    else if i = 5
        if m.listaEstado = "rede" or m.listaEstado = "local" then return Lg("Actualizando lista…")
        if m.guiaEstado = "rede" then return Tf("Actualizando guía… {n} MB", { n: Ini_Mb(m.guiaBytes) })
        return Lg("Descarga de nuevo tus canales y la programación")
    end if
    return Lg("Limpia la fila de inicio")
end function

sub Aj_Pintar()
    m.ajTit.text = Lg("Ajustes")
    for i = 0 to 6
        lin = m.ajLinhas[i]
        f = i = m.ajSel
        if f then lin.cx.blendColor = "0xFFFFFFFF" else lin.cx.blendColor = Hx("111A2E")
        if f then lin.ic.blendColor = Hx("0D1220") else lin.ic.blendColor = Hx("BFD1EB")
        lin.rot.text = Aj_Rotulo(i)
        if f then lin.rot.color = Hx("0B1020") else lin.rot.color = "0xFFFFFFFF"
        lin.val.text = Aj_Valor(i)
        if f then lin.val.color = Hx("3A4660") else lin.val.color = Hx("A9B4C8")
    end for
    m.ajEstado.text = Lg("Estado")
    if m.canais.Count() > 0
        m.ajL1.text = Tf("{n} canales en {g} grupos", { n: m.canais.Count(), g: m.grupos.Count() })
    else if m.listaEstado = "erro"
        m.ajL1.text = Lg("Lista") + ": " + Lg(m.listaErro)
    else if m.cfg.lista <> ""
        m.ajL1.text = Lg("Cargando canales…")
    else
        m.ajL1.text = Lg("Aún no agregas una lista")
    end if
    m.ajL3.text = ""
    if m.epg <> invalid and m.canais.Count() > 0
        n = 0
        for each c in m.canais
            if c.e <> "" then n = n + 1
        end for
        m.ajL2.text = Tf("{n} canales con guía", { n: n })
        d = AgoraS() - m.epg.at
        if d < 3600 then m.ajL3.text = Tf("Guía actualizada hace {n} min", { n: Int(d / 60) }) else m.ajL3.text = Tf("Guía actualizada hace {n} h", { n: Int(d / 3600) })
    else if m.guiaEstado = "erro"
        m.ajL2.text = Lg("Guía") + ": " + Lg(m.guiaErro)
    else if m.guiaEstado = "rede"
        m.ajL2.text = Tf("Actualizando guía… {n} MB", { n: Ini_Mb(m.guiaBytes) })
    else
        m.ajL2.text = Lg("Sin guía todavía")
    end if
    m.ajVer.text = "TV " + App_Versao()
    Ui_Teclas(m.ajTeclas, 1840, 1010, [["UD", Lg("Elegir")], ["OK", Lg("Cambiar")], ["BACK", Lg("Volver")]])
end sub

function Aj_Tecla(k as string) as boolean
    if k = "up"
        if m.ajSel > 0 then m.ajSel = m.ajSel - 1
    else if k = "down"
        if m.ajSel < 6 then m.ajSel = m.ajSel + 1
    else if k = "OK"
        i = m.ajSel
        if i <= 2
            Modal_Abrir(i)
            return true
        else if i = 3
            Aj_IdiomaCiclar()
        else if i = 4
            m.cfg.h12 = not m.cfg.h12
            Cfg_Salvar()
        else if i = 5
            Lista_Carregar(true)
            m.guiaForcar = true
            Toast(Lg("Actualizando lista y guía"))
        else if i = 6
            Cfg_RecentesLimpar()
            m.recCartoes = invalid
            Toast(Lg("Listo"))
        end if
    else if k = "back"
        if m.cfg.lista = ""
            m.tela = "boas"
        else
            Ini_Ir(false)
            return true
        end if
    end if
    App_Pintar()
    return true
end function

sub Modal_Construir()
    g = m.gModal
    Ui_Rect(g, 0, 0, 1920, 1080, "0x000000FF", 0.72)
    Ui_Caixa(g, 230, 160, 1460, 760, 38, Hx("111A2E"))
    m.mdTit = Ui_Txt(g, "titulo3", 286, 212, 900, "0xFFFFFFFF")
    m.mdAjuda = Ui_Bloco(g, "caption", 286, 278, 860, 2, 30, Hx("A9B4C8"))
    Ui_Caixa(g, 284, 354, 864, 96, 14, "0xFFFFFFFF", 0.25)
    Ui_Caixa(g, 286, 356, 860, 92, 13, Hx("070C18"))
    m.mdTxt = Ui_Txt(g, "plrcorpo", 314, 356, 800, "0xFFFFFFFF")
    m.mdTxt.height = 92
    m.mdTxt.vertAlign = "center"
    m.mdCursor = Ui_Rect(g, 314, 380, 3, 44, Hx("7CC4FF"))
    Ui_Caixa(g, 1240, 280, 360, 360, 14, "0xFFFFFFFF")
    m.mdQr = Ui_Img(g, 1260, 300, 320, 320, "scaleToFit")
    m.mdQrTit = Ui_Txt(g, "g22m", 1180, 664, 480, "0xFFFFFFFF", "center")
    m.mdQrAjuda = Ui_Bloco(g, "caption2", 1240, 702, 360, 3, 28, Hx("A9B4C8"))
    m.mdQrAjuda.horizAlign = "center"
    m.mdBtns = []
    for i = 0 to 3
        cx = Ui_Caixa(g, 0, 796, 200, 76, 38, Hx("22304F"))
        tx = Ui_Txt(g, "body", 0, 796, 200, "0xFFFFFFFF", "center")
        tx.height = 76
        tx.vertAlign = "center"
        m.mdBtns.Push({ cx: cx, tx: tx })
    end for
    g.visible = false
end sub

function Modal_Campo(c as integer) as string
    if c = 0 then return m.cfg.lista
    if c = 1 then return m.cfg.epg
    return m.cfg.tmdb
end function

function Modal_Titulo(c as integer) as string
    if c = 0 then return Lg("Lista de canales (M3U)")
    if c = 1 then return Lg("Guía de programación (EPG)")
    return Lg("Clave de TMDB")
end function

function Modal_Ajuda(c as integer) as string
    if c = 0 then return Lg("Pega la dirección completa de tu lista. Puede terminar en .m3u, .m3u8 o no tener extensión.")
    if c = 1 then return Lg("Opcional. Si la dejas vacía se usa la guía que indica tu lista. Puedes poner varias separadas por comas.")
    return Lg("Opcional. Con una clave de themoviedb.org se muestran pósters de lo que viste.")
end function

function App_Ip() as string
    ips = CreateObject("roDeviceInfo").GetIPAddrs()
    if type(ips) = "roAssociativeArray"
        for each k in ips
            if Str_Of(ips[k]) <> "" then return ips[k]
        end for
    end if
    return ""
end function

sub Modal_Abrir(campo as integer)
    m.modal = { campo: campo, txt: Modal_Campo(campo), foco: 1 }
    if m.modal.txt = "" then m.modal.foco = 0
    ip = App_Ip()
    if ip <> "" and m.server <> invalid and m.server.status = "pronto"
        m.server.textos = { lang: m.cfg.idioma, titulo: Modal_Titulo(campo), ajuda: Modal_Ajuda(campo), enviar: Lg("Enviar a la TV"), listo: Lg("Enviado a la TV"), nada: Lg("Abre un campo en la TV para escribir aquí"), nadaAjuda: Lg("Ve a Ajustes en la TV y elige lo que quieres escribir."), error: Lg("No se pudo enviar") }
        m.server.campo = { id: campo.ToStr() + "-" + Rnd(100000).ToStr(), titulo: Modal_Titulo(campo), valor: m.modal.txt }
        m.modal.id = m.server.campo.id
        m.mdQr.uri = "https://api.qrserver.com/v1/create-qr-code/?size=420x420&margin=0&data=" + ("http://" + ip + ":8888/").EncodeUriComponent()
        m.modal.qr = true
    else
        m.modal.qr = false
        m.mdQr.uri = ""
    end if
    App_Pintar()
end sub

sub Modal_Fechar()
    if m.server <> invalid then m.server.campo = {}
    m.modal = invalid
    if m.teclado <> invalid
        m.top.dialog = invalid
        m.teclado = invalid
    end if
end sub

sub onTextoFone()
    t = m.server.texto
    if m.modal = invalid or type(t) <> "roAssociativeArray" then return
    if Str_Of(t.id) <> Str_Of(m.modal.id) then return
    m.modal.txt = Str_Of(t.valor).Trim()
    m.modal.foco = 1
    Toast(Lg("Recibido desde tu teléfono"))
    App_Pintar()
end sub

sub Modal_Salvar()
    campo = m.modal.campo
    v = m.modal.txt.Trim()
    mudou = Modal_Campo(campo) <> v
    if campo = 0 then m.cfg.lista = v
    if campo = 1 then m.cfg.epg = v
    if campo = 2 then m.cfg.tmdb = v
    Cfg_Salvar()
    Modal_Fechar()
    if campo = 0
        if v = "" then return
        if mudou or m.canais.Count() = 0
            m.canais = []
            m.listaEstado = ""
            m.listaJaCarregou = false
            Lista_Carregar(true)
        end if
        if m.tela = "boas"
            m.tela = "inicio"
            m.zona = "fileiras"
        end if
        Toast(Lg("Lista guardada"))
    else if campo = 1
        if mudou then Guia_Talvez(true)
        Toast(Lg("Guía guardada"))
    else
        m.arteVisto = {}
        Toast(Lg("Clave guardada"))
    end if
end sub

sub Modal_Teclado()
    d = CreateObject("roSGNode", "StandardKeyboardDialog")
    if d = invalid
        d = CreateObject("roSGNode", "KeyboardDialog")
        d.text = m.modal.txt
    else
        d.text = m.modal.txt
    end if
    d.title = Modal_Titulo(m.modal.campo)
    d.buttons = [Lg("Guardar"), Lg("Cancelar")]
    d.observeField("buttonSelected", "onTeclado")
    d.observeField("wasClosed", "onTecladoFechou")
    m.teclado = d
    m.top.dialog = d
end sub

sub onTeclado()
    d = m.teclado
    if d = invalid then return
    if d.buttonSelected = 0 and m.modal <> invalid
        m.modal.txt = Str_Of(d.text).Trim()
        m.modal.foco = 1
    end if
    d.close = true
    m.top.dialog = invalid
    m.teclado = invalid
    App_Pintar()
end sub

sub onTecladoFechou()
    m.top.dialog = invalid
    m.teclado = invalid
    App_Pintar()
end sub

function Modal_Mostrar(s as string) as string
    if m.modal.campo = 2 and Len(s) > 8
        o = ""
        for i = 1 to Len(s) - 4
            o = o + "*"
        end for
        s = o + Right(s, 4)
    end if
    maxW = 800
    if Ui_Larg("plrcorpo", s) <= maxW then return s
    lo = 1
    hi = Len(s)
    while lo < hi
        md = Int((lo + hi) / 2)
        if Ui_Larg("plrcorpo", Mid(s, md)) > maxW then lo = md + 1 else hi = md
    end while
    return Mid(s, lo)
end function

sub Modal_Pintar()
    if m.modal = invalid
        m.gModal.visible = false
        return
    end if
    m.gModal.visible = true
    c = m.modal.campo
    m.mdTit.text = Modal_Titulo(c)
    m.mdAjuda.text = Modal_Ajuda(c)
    s = m.modal.txt
    if s = ""
        m.mdTxt.text = ""
        if c = 0
            m.mdTxt.text = "http://…"
            m.mdTxt.color = Hx("6B7790")
        end if
        m.mdCursor.translation = [314, 380]
    else
        v = Modal_Mostrar(s)
        m.mdTxt.text = v
        m.mdTxt.color = "0xFFFFFFFF"
        m.mdCursor.translation = [316 + Ui_Larg("plrcorpo", v), 380]
    end if
    m.mdQr.visible = m.modal.qr
    m.mdQrAjuda.visible = m.modal.qr
    if m.modal.qr
        m.mdQrTit.text = Lg("Escríbelo desde tu teléfono")
        m.mdQrAjuda.text = Lg("Escanea el código con la cámara. Tu teléfono debe estar en la misma red Wi-Fi que la TV.")
    else
        m.mdQrTit.text = ""
    end if
    rot = [Lg("Escribir con el control"), Lg("Guardar"), Lg("Borrar"), Lg("Cancelar")]
    x = 286
    for i = 0 to 3
        w = Ui_Larg("body", rot[i]) + 64
        f = m.modal.foco = i
        if f then cor = "0xFFFFFFFF" else cor = Hx("22304F")
        Ui_CaixaPor(m.mdBtns[i].cx, x, 796, w, 76, 38, cor, 1)
        m.mdBtns[i].tx.translation = [x, 796]
        m.mdBtns[i].tx.width = w
        m.mdBtns[i].tx.text = rot[i]
        if f then m.mdBtns[i].tx.color = Hx("0B1020") else m.mdBtns[i].tx.color = "0xFFFFFFFF"
        x = x + w + 20
    end for
end sub

function Modal_Tecla(k as string) as boolean
    if k = "left"
        if m.modal.foco > 0 then m.modal.foco = m.modal.foco - 1
    else if k = "right"
        if m.modal.foco < 3 then m.modal.foco = m.modal.foco + 1
    else if k = "OK"
        f = m.modal.foco
        if f = 0
            Modal_Teclado()
        else if f = 1
            Modal_Salvar()
        else if f = 2
            m.modal.txt = ""
            m.modal.foco = 0
        else
            Modal_Fechar()
        end if
    else if k = "back"
        Modal_Fechar()
    end if
    App_Pintar()
    return true
end function
