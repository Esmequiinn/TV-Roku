sub init()
    m.top.functionName = "rodar"
end sub

sub rodar()
    tok = m.top.tok
    r = Stp_Resolver(tok)
    if r = invalid
        m.top.res = { tok: tok, ok: false }
    else
        m.top.res = { tok: tok, ok: true, url: r.url, ref: r.ref }
    end if
end sub
