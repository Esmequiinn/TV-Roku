sub init()
    m.top.backgroundColor = "0x070C18FF"
    m.top.backgroundUri = ""
    m.relogio = CreateObject("roTimespan")
    Cfg_Carregar()
    Tx_Carregar()
    m.fundo = m.top.createChild("Poster")
    m.fundo.uri = "pkg:/images/bg.png"
    m.fundo.width = 1920
    m.fundo.height = 1080
    m.camadaSob = m.top.createChild("Group")
    m.preto = Ui_Rect(m.camadaSob, 0, 0, 1920, 1080, "0x000000FF")
    m.preto.visible = false
    m.video = m.top.createChild("Video")
    m.video.enableUI = false
    m.video.visible = false
    if m.video.hasField("bufferingBarVisibilityAuto") then m.video.bufferingBarVisibilityAuto = false
    if m.video.hasField("retrievingBarVisibilityAuto") then m.video.retrievingBarVisibilityAuto = false
    if m.video.hasField("disableScreenSaver") then m.video.disableScreenSaver = true
    m.ui = m.top.createChild("Group")
    m.gBoas = m.ui.createChild("Group")
    m.gInicio = m.ui.createChild("Group")
    m.gPlayer = m.ui.createChild("Group")
    m.gAjustes = m.ui.createChild("Group")
    m.gModal = m.ui.createChild("Group")
    m.gOver = m.ui.createChild("Group")
    m.modal = invalid
    m.teclado = invalid
    m.guiaForcar = false
    m.server = CreateObject("roSGNode", "ServerTask")
    m.server.observeField("texto", "onTextoFone")
    m.server.control = "RUN"
    Dd_Iniciar()
    Pl_Iniciar()
    Ini_Construir()
    Pl_Construir()
    Aj_Construir()
    Modal_Construir()
    Ov_Construir()
    if m.cfg.lista <> "" then m.tela = "inicio" else m.tela = "boas"
    m.tique = m.top.createChild("Timer")
    m.tique.duration = 0.5
    m.tique.repeat = true
    m.tique.observeField("fire", "onTique")
    m.tique.control = "start"
    m.nTique = 0
    m.top.setFocus(true)
    if m.cfg.lista <> "" then Lista_Carregar(false)
    App_Pintar()
    m.top.signalBeacon("AppLaunchComplete")
end sub

function App_Versao() as string
    a = CreateObject("roAppInfo")
    return a.GetVersion()
end function

sub onTique()
    m.nTique = m.nTique + 1
    Pl_Vigiar()
    Ov_Tique()
    if m.nTique mod 2 = 0
        Pl_MarcarRecente()
        Aviso_Vigiar()
        if m.guiaForcar and (m.listaEstado = "ok" or m.listaEstado = "erro")
            m.guiaForcar = false
            Guia_Talvez(true)
        else if m.nTique mod 120 = 0
            Guia_Talvez(false)
        end if
        if m.futEm <> invalid and AgoraS() - m.futEm > 60
            Fut_Montar()
            m.recCartoes = invalid
        end if
    end if
    if m.tela = "player" and m.listaAberta and Pl_Ms() - m.listaMexeuEm > 20000
        m.listaAberta = false
    end if
    if m.nTique mod 2 = 0 or m.tela = "player" then App_Pintar()
end sub

sub App_Pintar()
    if m.pintando = true then return
    m.pintando = true
    t = m.tela
    m.gBoas.visible = t = "boas"
    m.gInicio.visible = t = "inicio"
    m.gPlayer.visible = t = "player"
    m.gAjustes.visible = t = "ajustes"
    m.fundo.visible = t <> "player"
    m.preto.visible = t = "player"
    if t <> "inicio" then m.pvBorda.visible = false
    if t <> "inicio" then Ui_SpinnerVer(m.pvSpin, false)
    if t <> "player" then Ui_SpinnerVer(m.plSpin, false)
    if t = "boas"
        Boas_Pintar()
    else if t = "inicio"
        Ini_Pintar()
    else if t = "player"
        Pl_Pintar()
    else if t = "ajustes"
        Aj_Pintar()
    end if
    Modal_Pintar()
    if m.video.visible and m.modoVideo = "nada" then m.video.visible = false
    Guia_Enviar()
    Arte_Enviar()
    m.pintando = false
end sub

function onKeyEvent(k as string, press as boolean) as boolean
    if not press then return false
    if m.teclado <> invalid then return false
    if m.sair then return Sair_Tecla(k)
    if m.modal <> invalid then return Modal_Tecla(k)
    if m.menu <> invalid then return Menu_Tecla(k)
    if Aviso_Tecla(k) then
        App_Pintar()
        return true
    end if
    t = m.tela
    if t = "boas" then return Boas_Tecla(k)
    if t = "ajustes" then return Aj_Tecla(k)
    if t = "player" then return Pl_Tecla(k)
    if t = "inicio" then return Ini_Tecla(k)
    return false
end function
