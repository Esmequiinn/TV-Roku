sub init()
    m.caixa = m.top.createChild("Poster")
    m.caixa.uri = "pkg:/images/r20.9.png"
    m.caixa.blendColor = Hx("1A2540")
    m.ini = m.top.createChild("Label")
    m.ini.color = Hx("A9B4C8")
    m.ini.horizAlign = "center"
    m.ini.vertAlign = "center"
    m.img = m.top.createChild("Poster")
    m.img.loadDisplayMode = "scaleToFit"
    m.img.observeField("loadStatus", "carregou")
end sub

sub medir()
    w = m.top.w
    h = m.top.h
    if w <= 0 or h <= 0 then return
    lado = h
    if w < lado then lado = w
    Ui_CaixaPor(m.caixa, (w - lado) / 2, (h - lado) / 2, lado, lado, lado * 0.22, Hx("1A2540"), 1.0)
    if lado >= 80 then m.ini.font = Ui_Fonte("M", 38) else m.ini.font = Ui_Fonte("M", 20)
    m.ini.translation = [(w - lado) / 2, (h - lado) / 2]
    m.ini.width = lado
    m.ini.height = lado
    m.img.width = w
    m.img.height = h
    m.img.loadWidth = Int(w)
    m.img.loadHeight = Int(h)
    m.top.opacity = m.top.a
end sub

sub mudou()
    m.ini.text = Ui_Iniciais(m.top.nome)
    u = m.top.uri
    if u = ""
        m.img.uri = ""
        m.img.visible = false
        m.caixa.visible = true
        m.ini.visible = true
        return
    end if
    if m.img.uri <> u
        m.img.visible = false
        m.caixa.visible = true
        m.ini.visible = true
        m.img.uri = u
    end if
end sub

sub carregou()
    pronto = m.img.loadStatus = "ready"
    m.img.visible = pronto
    m.caixa.visible = not pronto
    m.ini.visible = not pronto
end sub
