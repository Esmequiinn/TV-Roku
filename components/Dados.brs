sub Dd_Iniciar()
    m.canais = []
    m.grupos = []
    m.porChave = {}
    m.epgUrlsLista = []
    m.grupoSel = -1
    m.filtro = []
    m.listaEstado = ""
    m.listaErro = ""
    m.listaJaCarregou = false
    m.epg = invalid
    m.progs = {}
    m.progsPend = {}
    m.progsFila = {}
    m.pedidoId = 0
    m.fut = []
    m.arte = {}
    m.arteFila = {}
    m.arteVisto = {}
    m.guiaEstado = ""
    m.guiaErro = ""
    m.guiaBytes = 0
    m.guiaUltimoPedido = 0
    m.dados = CreateObject("roSGNode", "DadosTask")
    m.dados.observeField("progs", "onProgs")
    m.dados.observeField("fut", "onFut")
    m.dados.control = "RUN"
    m.arteTask = CreateObject("roSGNode", "ArteTask")
    m.arteTask.observeField("arte", "onArte")
    m.arteTask.control = "RUN"
    j = invalid
    if CreateObject("roFileSystem").Exists("cachefs:/tv/epg.json") then j = ParseJson(ReadAsciiFile("cachefs:/tv/epg.json"))
    if type(j) = "roAssociativeArray" and Str_Of(j.dir) <> "" then Dd_EpgMeta(j)
end sub

sub Dd_EpgMeta(j as object)
    have = {}
    if type(j.have) = "roArray"
        for each k in j.have
            have[k] = true
        end for
    end if
    nomes = j.nomes
    if type(nomes) <> "roAssociativeArray" then nomes = {}
    m.epg = { dir: Str_Of(j.dir), sig: Str_Of(j.sig), at: ToInt(j.at, 0), have: have, nomes: nomes }
    m.progs = {}
    m.progsPend = {}
    m.progsFila = {}
    m.dados.pedido = { tipo: "fut", dir: m.epg.dir }
end sub

sub Lista_Carregar(rede as boolean)
    if m.cfg.lista = "" then return
    if m.listaTask <> invalid and m.listaEstado <> "ok" and m.listaEstado <> "erro" and m.listaEstado <> "" then return
    m.listaTask = CreateObject("roSGNode", "ListaTask")
    m.listaTask.observeField("estado", "onListaEstado")
    m.listaTask.observeField("res", "onListaRes")
    m.listaTask.pedido = { url: m.cfg.lista, rede: rede }
    m.listaEstado = "local"
    m.listaErro = ""
    m.listaTask.control = "RUN"
end sub

sub onListaEstado()
    m.listaEstado = m.listaTask.estado
    if m.listaEstado = "erro" then m.listaErro = m.listaTask.erro
    if m.listaEstado = "ok" or m.listaEstado = "erro" then Guia_Talvez(false)
    App_Pintar()
end sub

sub onListaRes()
    r = m.listaTask.res
    if type(r) <> "roAssociativeArray" then return
    chaveAntes = ""
    if m.canal >= 0 and m.canal < m.canais.Count() then chaveAntes = m.canais[m.canal].k
    canais = []
    idx = {}
    for each ln in Str_Of(r.pacote).Split(Chr(10))
        f = ln.Split(Chr(9))
        if f.Count() >= 7
            ops = []
            for each o in f[6].Split(Chr(1))
                if o <> ""
                    c2 = Instr(1, o, Chr(2))
                    if c2 > 0 then ops.Push({ u: Left(o, c2 - 1), h: Tv_HeadersDe(Mid(o, c2 + 1)) }) else ops.Push({ u: o, h: [] })
                end if
            end for
            idx[f[0]] = canais.Count()
            canais.Push({ k: f[0], n: f[1], l: f[2], g: f[3].ToInt(), t: f[4], nn: f[5], ops: ops, e: "" })
        end if
    end for
    m.canais = canais
    m.porChave = idx
    m.grupos = []
    if Str_Of(r.grupos) <> "" then m.grupos = Str_Of(r.grupos).Split(Chr(10))
    m.epgUrlsLista = []
    if Str_Of(r.epg) <> "" then m.epgUrlsLista = Str_Of(r.epg).Split(Chr(10))
    m.grupoSel = -1
    if m.cfg.grupo = "*favoritos" then m.grupoSel = -2
    if m.cfg.grupo <> "" and m.grupoSel = -1
        for i = 0 to m.grupos.Count() - 1
            if m.grupos[i] = m.cfg.grupo then m.grupoSel = i
        end for
    end if
    Lista_Filtro()
    Guia_Mapear()
    if m.canal >= 0
        k = chaveAntes
        if k = "" then k = m.cfg.ultimo
        m.canal = Lista_Canal(k)
        if m.canal < 0 then Pl_Parar()
    end if
    m.recCartoes = invalid
    if m.gSel >= m.filtro.Count() then m.gSel = 0
    if not m.listaJaCarregou
        m.listaJaCarregou = true
        if m.tela = "inicio" and m.modal = invalid
            c = Lista_Canal(m.cfg.ultimo)
            if c < 0 and m.canais.Count() > 0 then c = 0
            if c >= 0 then Pl_Ir(c, 0)
        end if
    end if
    Fut_Montar()
    App_Pintar()
end sub

function Lista_Canal(k as string) as integer
    if k = "" then return -1
    v = m.porChave[k]
    if v = invalid then return -1
    return v
end function

sub Lista_Filtro()
    m.filtro = []
    if m.grupoSel >= m.grupos.Count() or m.grupoSel < -2 then m.grupoSel = -1
    for i = 0 to m.canais.Count() - 1
        c = m.canais[i]
        if m.grupoSel = -2
            if m.favs.DoesExist(c.k) then m.filtro.Push(i)
        else if m.grupoSel < 0 or c.g = m.grupoSel
            m.filtro.Push(i)
        end if
    end for
end sub

function Lista_GrupoNome(g as integer) as string
    if g = -2 then return Lg("Favoritos")
    if g < 0 or g >= m.grupos.Count() then return Lg("Todos los canales")
    if m.grupos[g] = "" then return Lg("Sin grupo")
    return m.grupos[g]
end function

sub Lista_MudarGrupo(d as integer)
    if m.canais.Count() = 0 then return
    m.grupoSel = m.grupoSel + d
    if m.grupoSel < -2 then m.grupoSel = m.grupos.Count() - 1
    if m.grupoSel >= m.grupos.Count() then m.grupoSel = -2
    if m.grupoSel = -2
        m.cfg.grupo = "*favoritos"
    else if m.grupoSel >= 0
        m.cfg.grupo = m.grupos[m.grupoSel]
    else
        m.cfg.grupo = ""
    end if
    Cfg_Salvar()
    Lista_Filtro()
end sub

function Lista_Pos(c as integer) as integer
    for i = 0 to m.filtro.Count() - 1
        if m.filtro[i] = c then return i
    end for
    return -1
end function

function Lista_Numero(c as integer) as integer
    if m.grupoSel = -2
        p = Lista_Pos(c)
        if p >= 0 then return p + 1
    end if
    return c + 1
end function

sub Guia_Mapear()
    for each c in m.canais
        c.e = ""
        if m.epg <> invalid
            if c.t <> "" and m.epg.have.DoesExist(c.t)
                c.e = c.t
            else
                alvo = m.epg.nomes["n:" + c.nn]
                if alvo <> invalid and m.epg.have.DoesExist(alvo) then c.e = alvo
            end if
        end if
    end for
end sub

sub Guia_Talvez(forcar as boolean)
    if m.canais.Count() = 0 then return
    if m.epgTask <> invalid and m.guiaEstado = "rede" then return
    urls = []
    if m.cfg.epg <> ""
        for each u in m.cfg.epg.Replace(",", " ").Replace(Chr(10), " ").Split(" ")
            if u.Trim() <> "" then urls.Push(u.Trim())
        end for
    else
        urls = m.epgUrlsLista
    end if
    sig = urls.Join(",")
    agora = AgoraS()
    if not forcar and m.epg <> invalid and m.epg.sig = sig and agora - m.epg.at < 6 * 3600 then return
    if not forcar and m.guiaUltimoPedido > 0 and agora - m.guiaUltimoPedido < 1800 then return
    m.guiaUltimoPedido = agora
    if urls.Count() = 0
        m.guiaEstado = "erro"
        m.guiaErro = "Sin guía: agrega una en Ajustes"
        return
    end if
    ids = {}
    nomes = {}
    for each c in m.canais
        if c.t <> "" then ids[c.t] = true
        if c.nn <> "" then nomes[c.nn] = true
    end for
    m.epgTask = CreateObject("roSGNode", "EpgTask")
    m.epgTask.observeField("estado", "onEpgEstado")
    m.epgTask.observeField("bytes", "onEpgBytes")
    m.epgTask.pedido = { urls: urls, ids: ids, nomes: nomes, sig: sig }
    m.guiaEstado = "rede"
    m.guiaBytes = 0
    m.epgTask.control = "RUN"
end sub

sub onEpgBytes()
    m.guiaBytes = m.epgTask.bytes
end sub

sub onEpgEstado()
    e = m.epgTask.estado
    if e = "ok"
        m.guiaEstado = "ok"
        Dd_EpgMeta(m.epgTask.res)
        Guia_Mapear()
        App_Pintar()
    else if e = "erro"
        m.guiaEstado = "erro"
        m.guiaErro = m.epgTask.erro
        App_Pintar()
    end if
end sub

function Guia_Progs(c as integer) as dynamic
    if c < 0 or c >= m.canais.Count() then return []
    e = m.canais[c].e
    if e = "" or m.epg = invalid then return []
    v = m.progs[e]
    if v <> invalid then return v
    if not m.progsPend.DoesExist(e) then m.progsFila[e] = true
    return invalid
end function

sub Guia_Enviar()
    if m.progsFila.Count() = 0 or m.epg = invalid then return
    keys = m.progsFila.Keys()
    for each k in keys
        m.progsPend[k] = true
    end for
    m.progsFila = {}
    m.pedidoId = m.pedidoId + 1
    m.dados.pedido = { tipo: "progs", dir: m.epg.dir, keys: keys, id: m.pedidoId }
end sub

sub onProgs()
    r = m.dados.progs
    if type(r) <> "roAssociativeArray" or type(r.dados) <> "roAssociativeArray" then return
    if m.progs.Count() > 400 then m.progs = {}
    for each k in r.dados
        m.progs[k] = r.dados[k]
        m.progsPend.Delete(k)
    end for
    App_Pintar()
end sub

sub onFut()
    m.fut = m.dados.fut
    Fut_Montar()
    App_Pintar()
end sub

function Guia_ProgEm(lista as dynamic, t as integer) as integer
    if lista = invalid then return -1
    lo = 0
    hi = lista.Count() - 1
    while lo <= hi
        md = Int((lo + hi) / 2)
        p = lista[md]
        if t < p.a
            hi = md - 1
        else if t >= p.b
            lo = md + 1
        else
            return md
        end if
    end while
    return -1
end function

function Guia_Atual(c as integer) as dynamic
    lista = Guia_Progs(c)
    i = Guia_ProgEm(lista, AgoraS())
    if i < 0 then return invalid
    return lista[i]
end function

function Arte_De(titulo as string) as dynamic
    if titulo = "" then return invalid
    limpo = Tv_LimparTitulo(titulo)
    k = Tv_ChaveArte(limpo)
    if Len(k) < 2 then return invalid
    v = m.arte[k]
    if v <> invalid then return v
    if m.cfg.tmdb <> "" and not m.arteVisto.DoesExist(k) then m.arteFila[k] = limpo
    return invalid
end function

sub Arte_Enviar()
    if m.arteFila.Count() = 0 or m.cfg.tmdb = "" then return
    itens = []
    for each k in m.arteFila
        if itens.Count() < 8
            itens.Push({ k: k, q: m.arteFila[k] })
            m.arteVisto[k] = true
        end if
    end for
    for each it in itens
        m.arteFila.Delete(it.k)
    end for
    lang = "es-MX"
    if m.cfg.idioma = "en" then lang = "en-US"
    if m.cfg.idioma = "pt" then lang = "pt-BR"
    m.arteTask.pedido = { itens: itens, tmdb: m.cfg.tmdb, lang: lang }
end sub

sub onArte()
    r = m.arteTask.arte
    if type(r) <> "roAssociativeArray" then return
    for each k in r
        m.arte[k] = r[k]
    end for
    App_Pintar()
end sub
