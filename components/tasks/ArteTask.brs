sub init()
    m.top.functionName = "rodar"
end sub

sub rodar()
    porta = CreateObject("roMessagePort")
    m.top.observeField("pedido", porta)
    m.cache = invalid
    if CreateObject("roFileSystem").Exists("cachefs:/tv/arte.json") then m.cache = ParseJson(ReadAsciiFile("cachefs:/tv/arte.json"))
    if type(m.cache) <> "roAssociativeArray" or m.cache.Count() > 2500 then m.cache = {}
    while true
        msg = wait(0, porta)
        if type(msg) = "roSGNodeEvent"
            p = msg.getData()
            if type(p) = "roAssociativeArray" then At_Rodar(p)
        end if
    end while
end sub

sub At_Rodar(p as object)
    chave = Str_Of(p.tmdb)
    lang = Str_Of(p.lang)
    out = {}
    mudou = false
    agora = AgoraS()
    for each item in p.itens
        k = Str_Of(item.k)
        q = Str_Of(item.q)
        c = m.cache[k]
        if type(c) = "roAssociativeArray" and (Str_Of(c.p) <> "" or Str_Of(c.b) <> "" or agora - ToInt(c.at, 0) < 172800)
            out[k] = c
        else if chave <> ""
            c = At_Buscar(k, q, chave, lang)
            c.at = agora
            m.cache[k] = c
            out[k] = c
            mudou = true
        end if
    end for
    if mudou
        fs = CreateObject("roFileSystem")
        if not fs.Exists("cachefs:/tv/") then fs.CreateDirectory("cachefs:/tv/")
        WriteAsciiFile("cachefs:/tv/arte.json", FormatJson(m.cache))
    end if
    m.top.arte = out
end sub

function At_Buscar(k as string, q as string, chave as string, lang as string) as object
    c = { p: "", b: "" }
    cab = ["Accept: application/json"]
    if Len(chave) > 48
        cab.Push("Authorization: Bearer " + chave)
        url = "https://api.themoviedb.org/3/search/multi?language=" + lang + "&include_adult=false&query=" + q.EncodeUriComponent()
    else
        url = "https://api.themoviedb.org/3/search/multi?api_key=" + chave + "&language=" + lang + "&include_adult=false&query=" + q.EncodeUriComponent()
    end if
    r = Tv_Baixar(url, cab, 15000)
    j = ParseJson(r.body)
    if type(j) <> "roAssociativeArray" or type(j.results) <> "roArray" then return c
    for each x in j.results
        if type(x) = "roAssociativeArray"
            tipo = Str_Of(x.media_type)
            if tipo = "tv" or tipo = "movie"
                nome = Str_Of(x.name)
                if nome = "" then nome = Str_Of(x.title)
                orig = Str_Of(x.original_name)
                if orig = "" then orig = Str_Of(x.original_title)
                pp = Str_Of(x.poster_path)
                bp = Str_Of(x.backdrop_path)
                if (Tv_ChaveArte(nome) = k or Tv_ChaveArte(orig) = k) and (pp <> "" or bp <> "")
                    if pp <> "" then c.p = "https://image.tmdb.org/t/p/w342" + pp
                    if bp <> "" then c.b = "https://image.tmdb.org/t/p/w780" + bp
                    return c
                end if
            end if
        end if
    end for
    return c
end function
