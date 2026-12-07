function IsStr(v as dynamic) as boolean
    if v = invalid then return false
    return GetInterface(v, "ifString") <> invalid
end function

function Str_Of(v as dynamic) as string
    if IsStr(v) then return v
    return ""
end function

function ToInt(v as dynamic, padrao as integer) as integer
    if v = invalid then return padrao
    if GetInterface(v, "ifString") <> invalid then return v.ToInt()
    if GetInterface(v, "ifInt") <> invalid then return v
    if GetInterface(v, "ifLongInt") <> invalid then return v
    if GetInterface(v, "ifFloat") <> invalid then return Int(v)
    if GetInterface(v, "ifDouble") <> invalid then return Int(v)
    return padrao
end function

function Bool_Of(v as dynamic, padrao as boolean) as boolean
    if v = invalid then return padrao
    if GetInterface(v, "ifBoolean") <> invalid then return v
    return padrao
end function

function AgoraS() as integer
    return CreateObject("roDateTime").AsSeconds()
end function

sub Ceder(i as integer, cada as integer)
    if i mod cada = 0 then sleep(1)
end sub

function Tv_Ua() as string
    return "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"
end function

function Tv_Transfer(url as string, porta as object, cab as dynamic) as object
    t = CreateObject("roUrlTransfer")
    t.SetUrl(url)
    t.SetPort(porta)
    t.EnableEncodings(true)
    t.RetainBodyOnError(true)
    temUa = false
    if type(cab) = "roArray"
        for each h in cab
            if IsStr(h)
                c = Instr(1, h, ":")
                if c > 1
                    nome = Left(h, c - 1).Trim()
                    if LCase(nome) = "user-agent" then temUa = true
                    t.AddHeader(nome, Mid(h, c + 1).Trim())
                end if
            end if
        end for
    end if
    if not temUa then t.AddHeader("User-Agent", "Mozilla/5.0 (Roku) TV/1.0")
    if LCase(Left(url, 6)) = "https:"
        t.SetCertificatesFile("common:/certs/ca-bundle.crt")
        t.InitClientCertificates()
    end if
    return t
end function

function Tv_Baixar(url as string, cab as dynamic, espera as integer) as object
    porta = CreateObject("roMessagePort")
    t = Tv_Transfer(url, porta, cab)
    r = { code: 0, body: "" }
    if not t.AsyncGetToString() then return r
    msg = wait(espera, porta)
    if type(msg) = "roUrlEvent"
        r.code = msg.GetResponseCode()
        r.body = msg.GetString()
    else
        t.AsyncCancel()
    end if
    return r
end function

function Tv_RawUrl(url as string) as string
    u = url.Trim()
    low = LCase(u)
    p = ""
    if Left(low, 19) = "https://github.com/" then p = Mid(u, 20)
    if Left(low, 18) = "http://github.com/" then p = Mid(u, 19)
    if Left(low, 23) = "https://www.github.com/" then p = Mid(u, 24)
    if p = "" then return u
    b = Instr(1, p, "/blob/")
    k = 6
    if b = 0
        b = Instr(1, p, "/raw/")
        k = 5
    end if
    if b = 0 then return u
    out = "https://raw.githubusercontent.com/" + Left(p, b - 1) + "/" + Mid(p, b + k)
    q = Instr(1, out, "?raw=true")
    if q > 0 then out = Left(out, q - 1)
    return out
end function

function Tv_Acentos() as object
    return [["á", "a"], ["à", "a"], ["â", "a"], ["ã", "a"], ["ä", "a"], ["Á", "a"], ["À", "a"], ["Â", "a"], ["Ã", "a"], ["Ä", "a"], ["é", "e"], ["è", "e"], ["ê", "e"], ["ë", "e"], ["É", "e"], ["È", "e"], ["Ê", "e"], ["Ë", "e"], ["í", "i"], ["ì", "i"], ["î", "i"], ["ï", "i"], ["Í", "i"], ["Ì", "i"], ["Î", "i"], ["Ï", "i"], ["ó", "o"], ["ò", "o"], ["ô", "o"], ["õ", "o"], ["ö", "o"], ["Ó", "o"], ["Ò", "o"], ["Ô", "o"], ["Õ", "o"], ["Ö", "o"], ["ú", "u"], ["ù", "u"], ["û", "u"], ["ü", "u"], ["Ú", "u"], ["Ù", "u"], ["Û", "u"], ["Ü", "u"], ["ñ", "n"], ["Ñ", "n"], ["ç", "c"], ["Ç", "c"]]
end function

function Tv_SemAcento(s as string) as string
    if m.tvAc = invalid then m.tvAc = Tv_Acentos()
    out = s
    for each par in m.tvAc
        if Instr(1, out, par[0]) > 0 then out = out.Replace(par[0], par[1])
    end for
    return out
end function

function Tv_Norm(s as string) as string
    if m.tvReBr = invalid
        m.tvReBr = CreateObject("roRegex", "\([^)]*\)|\[[^\]]*\]|\{[^}]*\}", "")
        m.tvReNa = CreateObject("roRegex", "[^a-z0-9]+", "")
        m.tvFora = { hd: 1, fhd: 1, sd: 1, uhd: 1, "4k": 1, hevc: 1, h265: 1, h264: 1, "1080p": 1, "1080": 1, "720p": 1, "720": 1, backup: 1, alt: 1, tv: 1, hq: 1, lq: 1, fullhd: 1, "50fps": 1, "60fps": 1 }
    end if
    t = m.tvReBr.ReplaceAll(s, "")
    t = LCase(Tv_SemAcento(t))
    t = m.tvReNa.ReplaceAll(t, " ").Trim()
    if t = "" then return ""
    out = ""
    for each tok in t.Split(" ")
        if tok <> "" and not m.tvFora.DoesExist(tok) then out = out + tok
    end for
    if out = "" then out = t.Replace(" ", "")
    return out
end function

function Tv_Dobrar(s as string) as string
    if m.tvReDob = invalid then m.tvReDob = CreateObject("roRegex", "[^a-z0-9.\-]", "")
    t = LCase(Tv_SemAcento(s))
    return m.tvReDob.ReplaceAll(t, " ")
end function

function Tv_Contem(s as string, lista as object) as boolean
    for each x in lista
        if Instr(1, s, x) > 0 then return true
    end for
    return false
end function

function Tv_Futebol(titulo as string, cat as string, desc as string) as boolean
    if m.tvFut = invalid
        m.tvFut = {
            nao: ["futbol americano", "american football", "nfl", "ncaa", "college football", "cfl ", "rugby", "futebol americano", "fantasy football", "flag football", "beach soccer"],
            cat: ["futbol", "soccer", "futebol", "calcio", "football"],
            ligas: ["liga mx", "premier league", "laliga", "la liga", "champions league", "liga de campeones", "europa league", "conference league", "serie a", "bundesliga", "ligue 1", "mls", "libertadores", "sudamericana", "concacaf", "copa america", "eurocopa", "mundial", "fifa", "uefa", "liga expansion", "liga premier", "copa del rey", "fa cup", "brasileirao", "liga profesional", "eredivisie", "liga portugal", "saudi pro", "copa mx", "leagues cup", "futbol", "futebol", "soccer", "liga betplay", "primera division", "championship", "copa do brasil", "carabao", "supercopa", "liga f", "nwsl", "femenil"],
            vivo: ["en vivo", "en directo", "live", "ao vivo", "partido", "jornada", "match", "final", "semifinal", "cuartos"]
        }
    end if
    f = m.tvFut
    t = " " + Tv_Dobrar(titulo) + " "
    c = Tv_Dobrar(cat)
    d = Tv_Dobrar(Left(desc, 199))
    if Tv_Contem(t, f.nao) or Tv_Contem(c, f.nao) or Tv_Contem(d, f.nao) then return false
    catSoc = Tv_Contem(c, f.cat)
    liga = Tv_Contem(t, f.ligas) or Tv_Contem(c, f.ligas) or Tv_Contem(d, f.ligas)
    if not catSoc and not liga then return false
    duelo = Instr(1, t, " vs ") > 0 or Instr(1, t, " vs. ") > 0 or Instr(1, t, " v ") > 0 or Instr(1, t, " x ") > 0 or Instr(1, t, " v. ") > 0
    if not duelo and catSoc and Instr(1, t, " - ") > 0 then duelo = true
    if duelo then return true
    return catSoc and Tv_Contem(t, f.vivo)
end function

function Tv_ChaveArte(s as string) as string
    if m.tvReArte = invalid then m.tvReArte = CreateObject("roRegex", "[^a-z0-9]+", "")
    t = LCase(Tv_SemAcento(s))
    return m.tvReArte.ReplaceAll(t, " ").Trim()
end function

function Tv_LimparTitulo(titulo as string) as string
    if m.tvReLimp = invalid
        m.tvReLimp = CreateObject("roRegex", "\([^)]*\)|\[[^\]]*\]", "")
        m.tvReEp = CreateObject("roRegex", "(^|\s)[SsTt]\d+\s?[Ee]\d+.*$", "")
    end if
    t = m.tvReLimp.ReplaceAll(titulo, "")
    for each corte in [" - ", " | ", " – ", " — ", " // "]
        c = Instr(1, t, corte)
        if c > 1 then t = Left(t, c - 1)
    end for
    t = m.tvReEp.ReplaceAll(t, "")
    for each fim in [" en vivo", " estreno", " nuevo", " live", " new", " ao vivo", " hd", " (r)"]
        if Len(t) >= Len(fim) and LCase(Right(t, Len(fim))) = fim then t = Left(t, Len(t) - Len(fim))
    end for
    t = t.Trim()
    while Len(t) > 0 and Instr(1, ":,-", Right(t, 1)) > 0
        t = Left(t, Len(t) - 1).Trim()
    end while
    return t
end function

function Tv_HeadersDe(cab as string) as object
    out = []
    if cab = "" then return out
    for each h in cab.Split(Chr(3))
        if h <> "" then out.Push(h)
    end for
    return out
end function
