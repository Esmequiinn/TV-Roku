function Cfg_Sec() as object
    if m.reg = invalid then m.reg = CreateObject("roRegistrySection", "tv")
    return m.reg
end function

function Cfg_Json(chave as string, padrao as dynamic) as dynamic
    s = Cfg_Sec()
    if not s.Exists(chave) then return padrao
    v = ParseJson(s.Read(chave))
    if v = invalid then return padrao
    return v
end function

sub Cfg_Gravar(chave as string, v as dynamic)
    s = Cfg_Sec()
    s.Write(chave, FormatJson(v))
    s.Flush()
end sub

sub Cfg_Carregar()
    c = Cfg_Json("cfg", {})
    if type(c) <> "roAssociativeArray" then c = {}
    m.cfg = { lista: Str_Of(c.lista), epg: Str_Of(c.epg), tmdb: Str_Of(c.tmdb), idioma: Str_Of(c.idioma), h12: Bool_Of(c.h12, false), ultimo: Str_Of(c.ultimo), anterior: Str_Of(c.anterior), grupo: Str_Of(c.grupo) }
    if m.cfg.idioma = ""
        loc = LCase(CreateObject("roDeviceInfo").GetCurrentLocale())
        m.cfg.idioma = "es"
        if Left(loc, 2) = "en" then m.cfg.idioma = "en"
        if Left(loc, 2) = "pt" then m.cfg.idioma = "pt"
    end if
    m.favs = {}
    f = Cfg_Json("favs", [])
    if type(f) = "roArray"
        for each k in f
            if IsStr(k) then m.favs[k] = true
        end for
    end if
    m.recentes = Cfg_Json("rec", [])
    if type(m.recentes) <> "roArray" then m.recentes = []
    m.avisos = Cfg_Json("avisos", [])
    if type(m.avisos) <> "roArray" then m.avisos = []
end sub

sub Cfg_Salvar()
    Cfg_Gravar("cfg", m.cfg)
end sub

function Cfg_Favorito(k as string) as boolean
    return m.favs.DoesExist(k)
end function

function Cfg_FavoritoAlternar(k as string) as boolean
    if m.favs.DoesExist(k)
        m.favs.Delete(k)
        on = false
    else
        m.favs[k] = true
        on = true
    end if
    Cfg_Gravar("favs", m.favs.Keys())
    return on
end function

sub Cfg_RecenteMarcar(k as string, canal as string, titulo as string, icone as string, fim as integer)
    nova = [{ k: k, c: canal, t: titulo, i: icone, q: AgoraS(), f: fim }]
    for each r in m.recentes
        if not (Str_Of(r.k) = k and Str_Of(r.t) = titulo) and nova.Count() < 16 then nova.Push(r)
    end for
    if Len(icone) > 400 then nova[0].i = ""
    m.recentes = nova
    Cfg_Gravar("rec", m.recentes)
end sub

sub Cfg_RecentesLimpar()
    m.recentes = []
    Cfg_Gravar("rec", m.recentes)
end sub

function Cfg_AvisoExiste(k as string, ini as integer) as boolean
    for each a in m.avisos
        if Str_Of(a.k) = k and ToInt(a.a, 0) = ini then return true
    end for
    return false
end function

function Cfg_AvisoAlternar(k as string, canal as string, titulo as string, ini as integer, fim as integer) as boolean
    nova = []
    achou = false
    for each a in m.avisos
        if Str_Of(a.k) = k and ToInt(a.a, 0) = ini then achou = true else nova.Push(a)
    end for
    if not achou
        if nova.Count() >= 40 then nova.Shift()
        nova.Push({ k: k, c: canal, t: titulo, a: ini, b: fim, d: false })
    end if
    m.avisos = nova
    Cfg_Gravar("avisos", m.avisos)
    return not achou
end function

sub Cfg_AvisosLimpar(agora as integer)
    nova = []
    for each a in m.avisos
        fim = ToInt(a.b, 0)
        if fim = 0 then fim = ToInt(a.a, 0) + 3600
        if fim > agora then nova.Push(a)
    end for
    if nova.Count() <> m.avisos.Count()
        m.avisos = nova
        Cfg_Gravar("avisos", m.avisos)
    end if
end sub
