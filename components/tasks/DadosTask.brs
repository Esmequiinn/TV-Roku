sub init()
    m.top.functionName = "rodar"
end sub

sub rodar()
    porta = CreateObject("roMessagePort")
    m.top.observeField("pedido", porta)
    while true
        msg = wait(0, porta)
        if type(msg) = "roSGNodeEvent"
            p = msg.getData()
            if type(p) = "roAssociativeArray"
                if p.tipo = "progs" then Dt_Progs(p)
                if p.tipo = "fut" then Dt_Fut(p)
            end if
        end if
    end while
end sub

function Dt_Shard(id as string) as integer
    h = 0
    for i = 1 to Len(id)
        h = (h * 31 + Asc(Mid(id, i, 1))) mod 65521
    end for
    return h mod 64
end function

sub Dt_Progs(p as object)
    dir = Str_Of(p.dir)
    porShard = {}
    for each k in p.keys
        if IsStr(k) and k <> ""
            s = Dt_Shard(k).ToStr()
            if not porShard.DoesExist(s) then porShard[s] = {}
            porShard[s][k] = true
        end if
    end for
    out = {}
    for each k in p.keys
        if IsStr(k) and k <> "" then out[k] = []
    end for
    for each s in porShard
        quer = porShard[s]
        txt = ReadAsciiFile(dir + "s" + s + ".tsv")
        if txt <> ""
            for each ln in txt.Split(Chr(10))
                t1 = Instr(1, ln, Chr(9))
                if t1 > 1
                    ch = Left(ln, t1 - 1)
                    if quer.DoesExist(ch)
                        f = ln.Split(Chr(9))
                        if f.Count() >= 9
                            out[ch].Push({ a: f[1].ToInt(), b: f[2].ToInt(), t: f[3], s: f[4], d: f[5], c: f[6], i: f[7], f: f[8] = "1" })
                        end if
                    end if
                end if
            end for
        end if
    end for
    for each ch in out
        lista = out[ch]
        lista.SortBy("a")
        limpa = []
        for each pr in lista
            n = limpa.Count()
            if n = 0 or pr.a >= limpa[n - 1].b - 60 then limpa.Push(pr)
        end for
        out[ch] = limpa
    end for
    m.top.progs = { id: ToInt(p.id, 0), dados: out }
end sub

sub Dt_Fut(p as object)
    out = []
    txt = ReadAsciiFile(Str_Of(p.dir) + "fut.tsv")
    for each ln in txt.Split(Chr(10))
        f = ln.Split(Chr(9))
        if f.Count() >= 6 then out.Push({ k: f[0], a: f[1].ToInt(), b: f[2].ToInt(), t: f[3], s: f[4], c: f[5] })
    end for
    m.top.fut = out
end sub
