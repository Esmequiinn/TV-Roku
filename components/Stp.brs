function Stp_Mapa() as object
    return {
        canal5: "stp:canal5mx",
        azteca7: "stp:azteca7",
        telefe: "stp:telefe",
        espn: "stp:espnmx",
        espn2: "stp:espn2mx",
        espn3: "stp:espn3mx",
        espn4: "stp:espn4",
        espn5: "stp:espn5",
        espn6: "stp:espn6",
        espn7: "stp:espn7",
        espnpremium: "stp:espnpremium",
        tudn: "stp:tudnmx",
        foxsports: "stp:foxsportsmx",
        foxsports2: "stp:foxsports2mx",
        foxsports3: "stp:foxsports3mx",
        winsports: "stp:winsports",
        dsports: "stp:dsports;stp:dsports2;stp:dsportsplus",
        tntsports: "stp:tntsports",
        unicable: "tgh:unicable",
        aztecauno: "tgh:aztecauno",
        disneychannel: "tgh:disneychannel",
        cartoonnetwork: "tgh:cartoonnetwork",
        tooncast: "tgh:tooncast",
        discoverychannel: "tgh:discoverychannel",
        history: "tgh:history",
        history2: "tgh:history2",
        natgeo: "tgh:natgeo",
        nationalgeographic: "tgh:natgeo",
        universalchannel: "tgh:universalchannel",
        universal: "tgh:universalchannel",
        tnt: "tgh:tnt",
        tntseries: "tgh:tntseries",
        starchannel: "tgh:starchannel",
        cinemax: "tgh:cinemax",
        space: "tgh:space",
        warnerchannel: "tgh:warnerchannel",
        warner: "tgh:warnerchannel",
        cinecanal: "tgh:cinecanal",
        fx: "tgh:fx",
        axn: "tgh:axn",
        amc: "tgh:amc",
        studiouniversal: "tgh:studiouniversal",
        golden: "tgh:golden",
        goldenedge: "tgh:goldenedge",
        canalsony: "tgh:canalsony",
        sony: "tgh:canalsony",
        distritocomedia: "tgh:distritocomedia"
    }
end function

function Stp_Ids(norm as string) as object
    out = []
    if norm = "" then return out
    if m.stpMapa = invalid then m.stpMapa = Stp_Mapa()
    v = m.stpMapa[norm]
    if v = invalid then return out
    for each base in v.Split(";")
        if Left(base, 4) = "tgh:"
            for each srv in ["live", "live2", "live3"]
                out.Push(base + "@" + srv)
            end for
        else
            out.Push(base)
        end if
    end for
    return out
end function

function Stp_Es(url as string) as boolean
    return Left(url, 4) = "stp:" or Left(url, 4) = "tgh:"
end function

function Stp_Etiqueta(tok as string) as string
    if Left(tok, 4) = "tgh:" then return "tvgratishd"
    return "streamtp"
end function

function Stp_Cab(tok as string, ref as string) as object
    if Left(tok, 4) = "tgh:"
        r = ref
        if r = "" then r = "https://regionales.saohgdassregions.com/"
        origem = "https://regionales.saohgdassregions.com"
        p = Instr(1, r, "://")
        if p > 0
            e = Instr(p + 3, r, "/")
            if e > 0 then origem = Left(r, e - 1) else origem = r
        end if
        return ["User-Agent: " + Tv_Ua(), "Referer: " + r, "Origin: " + origem]
    end if
    return ["User-Agent: " + Tv_Ua(), "Referer: https://streamtp99a.sbs/", "Origin: https://streamtp99a.sbs"]
end function

function Stp_Ok(c as string) as boolean
    if c >= "a" and c <= "z" then return true
    if c >= "A" and c <= "Z" then return true
    if c >= "0" and c <= "9" then return true
    return Instr(1, ":/.?=&-_%", c) > 0
end function

function Stp_Url(html as string, agulha as string, aceitaPv as boolean) as string
    h = Instr(1, html, agulha)
    if h = 0 then return ""
    ini = h
    while ini > 1
        c = Mid(html, ini - 1, 1)
        if Stp_Ok(c) or (aceitaPv and c = ";") then ini = ini - 1 else exit while
    end while
    fim = h
    n = Len(html)
    while fim <= n
        c = Mid(html, fim, 1)
        if Stp_Ok(c) or (aceitaPv and c = ";") then fim = fim + 1 else exit while
    end while
    return Mid(html, ini, fim - ini)
end function

function Stp_M3u8(html as string) as string
    for each marca in ["domhsd", "regionales", "mono.m3u8", "index.m3u8", ".m3u8"]
        u = Stp_Url(html, marca, false)
        if u <> "" and Instr(1, u, ".m3u8") > 0
            p = Instr(1, u, "http")
            if p > 1 then u = Mid(u, p)
            if Left(u, 4) = "http" then return u
            if Left(u, 2) = "//" then return "https:" + u
            return "https://" + u
        end if
    end for
    return ""
end function

function Stp_ResolverStp(id as string) as object
    r = Tv_Baixar("https://streamtp99a.sbs/global1.php?stream=" + id, ["User-Agent: " + Tv_Ua(), "Referer: https://streamtp99a.sbs/"], 10000)
    if r.body = "" then return invalid
    u = Stp_M3u8(r.body.Replace("\/", "/"))
    if u = "" then return invalid
    return { url: u, ref: "" }
end function

function Stp_ResolverTgh(carga as string) as object
    at = Instr(1, carga, "@")
    id = carga
    srv = "live"
    if at > 0
        id = Left(carga, at - 1)
        if Mid(carga, at + 1) <> "" then srv = Mid(carga, at + 1)
    end if
    cab = ["User-Agent: " + Tv_Ua(), "Referer: https://www.televisiongratishd.org/" + id + "-en-vivo.php"]
    r = Tv_Baixar("https://www.televisiongratishd.org/" + srv + "/core.php?canal=" + id, cab, 8000)
    if r.body = "" then return invalid
    s = Stp_Url(r.body.Replace("\/", "/"), "stream.php?canal=", true).Replace("&amp;", "&")
    if Left(s, 4) <> "http" then return invalid
    r2 = Tv_Baixar(s, cab, 8000)
    if r2.body = "" then return invalid
    u = Stp_M3u8(r2.body.Replace("\/", "/"))
    if u = "" then return invalid
    return { url: u, ref: s }
end function

function Stp_Resolver(tok as string) as object
    if Left(tok, 4) = "tgh:" then return Stp_ResolverTgh(Mid(tok, 5))
    if Left(tok, 4) = "stp:" then return Stp_ResolverStp(Mid(tok, 5))
    return invalid
end function
