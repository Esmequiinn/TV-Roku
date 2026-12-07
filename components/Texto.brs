function Lg(s as string) as string
    if m.tx = invalid then Tx_Carregar()
    v = m.tx[s]
    if v = invalid then return s
    return v
end function

sub Tx_Carregar()
    lang = "es"
    if m.cfg <> invalid then lang = Str_Of(m.cfg.idioma)
    m.tx = {}
    m.tx.SetModeCaseSensitive()
    if lang = "en" then Tx_Preencher(m.tx, Tx_En())
    if lang = "pt" then Tx_Preencher(m.tx, Tx_Pt())
end sub

sub Tx_Preencher(dst as object, pares as object)
    i = 0
    while i + 1 < pares.Count()
        dst[pares[i]] = pares[i + 1]
        i = i + 2
    end while
end sub

function Tx_En() as object
    return [
        "Te damos la bienvenida a TV", "Welcome to TV",
        "Para empezar, agrega la dirección de tu lista de canales (M3U). Puedes escribirla con el control, con un teclado o desde tu teléfono.", "To get started, add the address of your channel list (M3U). You can type it with the remote or from your phone.",
        "Agregar lista de canales", "Add channel list",
        "Idioma", "Language",
        "Ajustes", "Settings",
        "Hoy", "Today", "Mañana", "Tomorrow",
        "Domingo", "Sunday", "Lunes", "Monday", "Martes", "Tuesday", "Miércoles", "Wednesday", "Jueves", "Thursday", "Viernes", "Friday", "Sábado", "Saturday",
        "Visto recientemente", "Recently watched",
        "Fútbol en vivo y próximo", "Live and upcoming soccer",
        "Guía de programación", "TV guide",
        "Baja para ver qué hay en tus canales", "Scroll down to see what's on your channels",
        "▼  Guía de programación", "▼  TV guide",
        "hace {n} min", "{n} min ago", "hace {n} h", "{n} h ago", "hace {n} días", "{n} days ago",
        "EN VIVO", "LIVE", "MÁS TARDE", "LATER", "ANTES", "EARLIER",
        "Fútbol", "Soccer", "FÚTBOL", "SOCCER",
        "Cargando canales…", "Loading channels…",
        "Descargando lista… {n} MB", "Downloading list… {n} MB",
        "No se pudo cargar la lista", "Couldn't load the list",
        "Revisa la dirección en Ajustes", "Check the address in Settings",
        "Abrir ajustes", "Open settings",
        "Actualizando guía… {n} MB", "Updating guide… {n} MB",
        "Sin señal en este canal", "No signal on this channel",
        "{d} · {h} · quedan {n} min", "{d} · {h} · {n} min left",
        "Sin programación en este horario", "Nothing scheduled at this time",
        "Sin guía para este canal", "No guide for this channel",
        "Avisarme", "Remind me", "Pantalla completa", "Full screen", "Ver", "Watch", "Favorito", "Favorite", "Grupo", "Group", "Opciones", "Options",
        "Aún no tienes favoritos. Agrégalos desde el menú *", "You have no favorites yet. Add them from the * menu.",
        "No hay canales en este grupo", "There are no channels in this group",
        "Sin programación", "No schedule", "Sin guía", "No guide",
        "Favoritos", "Favorites", "Todos los canales", "All channels", "Sin grupo", "No group",
        "Canales", "Channels",
        "Opción {n} de {t}", "Option {n} of {t}",
        "A continuación", "Up next",
        "Sin información de programación", "No schedule information",
        "Con aviso", "Reminder set",
        "Este canal no está disponible", "This channel isn't available",
        "Probamos todas sus opciones sin éxito.", "We tried all of its options without luck.",
        "Agregado a favoritos", "Added to favorites", "Quitado de favoritos", "Removed from favorites",
        "Este canal solo tiene una opción", "This channel only has one option",
        "Probando opción {n} de {t}", "Trying option {n} of {t}",
        "No hay canal anterior", "No previous channel",
        "Este programa ya empezó", "This show already started",
        "Te avisaré cuando empiece", "I'll let you know when it starts",
        "Aviso eliminado", "Reminder removed",
        "Está por empezar", "About to start",
        "Ver ahora", "Watch now", "Cerrar", "Close",
        "Salir", "Exit", "Cancelar", "Cancel", "¿Salir de TV?", "Exit TV?",
        "Lista de canales (M3U)", "Channel list (M3U)",
        "Guía de programación (EPG)", "TV guide (EPG)",
        "Clave de TMDB", "TMDB key",
        "Formato de hora", "Time format",
        "Actualizar lista y guía ahora", "Update list and guide now",
        "Borrar vistos recientemente", "Clear recently watched",
        "Pega la dirección completa de tu lista. Puede terminar en .m3u, .m3u8 o no tener extensión.", "Paste the full address of your list. It can end in .m3u, .m3u8 or have no extension.",
        "Opcional. Si la dejas vacía se usa la guía que indica tu lista. Puedes poner varias separadas por comas.", "Optional. If empty, the guide from your list is used. You can add several separated by commas.",
        "Opcional. Con una clave de themoviedb.org se muestran pósters de lo que viste.", "Optional. With a themoviedb.org key, posters of what you watched are shown.",
        "Lista guardada", "List saved", "Guía guardada", "Guide saved", "Clave guardada", "Key saved",
        "Recibido desde tu teléfono", "Received from your phone",
        "Escribir con el control", "Type with the remote", "Guardar", "Save", "Borrar", "Clear",
        "Escríbelo desde tu teléfono", "Type it from your phone",
        "Escanea el código con la cámara. Tu teléfono debe estar en la misma red Wi-Fi que la TV.", "Scan the code with your camera. Your phone must be on the same Wi-Fi network as the TV.",
        "Sin configurar", "Not set", "Automática (la de tu lista)", "Automatic (from your list)",
        "12 horas (8:30 p. m.)", "12 hours (8:30 PM)", "24 horas (20:30)", "24 hours (20:30)",
        "Actualizando lista…", "Updating list…",
        "Descarga de nuevo tus canales y la programación", "Download your channels and schedule again",
        "Limpia la fila de inicio", "Clears the home row",
        "Actualizando lista y guía", "Updating list and guide",
        "Listo", "Done", "Elegir", "Choose", "Cambiar", "Change", "Volver", "Back",
        "Estado", "Status",
        "{n} canales en {g} grupos", "{n} channels in {g} groups",
        "Aún no agregas una lista", "You haven't added a list yet",
        "{n} canales con guía", "{n} channels with guide",
        "Sin guía todavía", "No guide yet",
        "Guía actualizada hace {n} min", "Guide updated {n} min ago",
        "Guía actualizada hace {n} h", "Guide updated {n} h ago",
        "Lista", "List", "Guía", "Guide", "Versión {v}", "Version {v}",
        "Sin conexión con la lista", "No connection to the list",
        "La dirección no es una lista M3U", "The address is not an M3U list",
        "La lista no tiene canales en vivo", "The list has no live channels",
        "Sin conexión con la guía", "No connection to the guide",
        "La guía no coincide con tus canales", "The guide doesn't match your channels",
        "Sin guía: agrega una en Ajustes", "No guide: add one in Settings",
        "Agregar a favoritos", "Add to favorites", "Quitar de favoritos", "Remove from favorites",
        "Quitar aviso", "Remove reminder", "Descripción", "Description",
        "Lista de canales", "Channel list", "Ir a la guía", "Go to guide",
        "Canal anterior", "Previous channel",
        "Elige un programa que no haya empezado con ◀ ▶", "Pick a show that hasn't started with ◀ ▶",
        "Escribe la dirección", "Type the address",
        "Enviar a la TV", "Send to TV", "Enviado a la TV", "Sent to TV",
        "Abre un campo en la TV para escribir aquí", "Open a field on the TV to type here",
        "Ve a Ajustes en la TV y elige lo que quieres escribir.", "Go to Settings on the TV and choose what you want to type.",
        "No se pudo enviar", "Couldn't send",
        "Ya agregaste esta lista", "You already added this list"
    ]
end function

function Tx_Pt() as object
    return [
        "Te damos la bienvenida a TV", "Boas-vindas à TV",
        "Para empezar, agrega la dirección de tu lista de canales (M3U). Puedes escribirla con el control, con un teclado o desde tu teléfono.", "Para começar, adicione o endereço da sua lista de canais (M3U). Você pode digitá-lo com o controle ou pelo celular.",
        "Agregar lista de canales", "Adicionar lista de canais",
        "Idioma", "Idioma",
        "Ajustes", "Ajustes",
        "Hoy", "Hoje", "Mañana", "Amanhã",
        "Domingo", "Domingo", "Lunes", "Segunda", "Martes", "Terça", "Miércoles", "Quarta", "Jueves", "Quinta", "Viernes", "Sexta", "Sábado", "Sábado",
        "Visto recientemente", "Vistos recentemente",
        "Fútbol en vivo y próximo", "Futebol ao vivo e próximo",
        "Guía de programación", "Guia de programação",
        "Baja para ver qué hay en tus canales", "Desça para ver o que passa nos seus canais",
        "▼  Guía de programación", "▼  Guia de programação",
        "hace {n} min", "há {n} min", "hace {n} h", "há {n} h", "hace {n} días", "há {n} dias",
        "EN VIVO", "AO VIVO", "MÁS TARDE", "MAIS TARDE", "ANTES", "ANTES",
        "Fútbol", "Futebol", "FÚTBOL", "FUTEBOL",
        "Cargando canales…", "Carregando canais…",
        "Descargando lista… {n} MB", "Baixando lista… {n} MB",
        "No se pudo cargar la lista", "Não foi possível carregar a lista",
        "Revisa la dirección en Ajustes", "Confira o endereço em Ajustes",
        "Abrir ajustes", "Abrir ajustes",
        "Actualizando guía… {n} MB", "Atualizando guia… {n} MB",
        "Sin señal en este canal", "Sem sinal neste canal",
        "{d} · {h} · quedan {n} min", "{d} · {h} · faltam {n} min",
        "Sin programación en este horario", "Sem programação neste horário",
        "Sin guía para este canal", "Sem guia para este canal",
        "Avisarme", "Me avisar", "Pantalla completa", "Tela cheia", "Ver", "Assistir", "Favorito", "Favorito", "Grupo", "Grupo", "Opciones", "Opções",
        "Aún no tienes favoritos. Agrégalos desde el menú *", "Você ainda não tem favoritos. Adicione pelo menu *",
        "No hay canales en este grupo", "Não há canais neste grupo",
        "Sin programación", "Sem programação", "Sin guía", "Sem guia",
        "Favoritos", "Favoritos", "Todos los canales", "Todos os canais", "Sin grupo", "Sem grupo",
        "Canales", "Canais",
        "Opción {n} de {t}", "Opção {n} de {t}",
        "A continuación", "A seguir",
        "Sin información de programación", "Sem informação de programação",
        "Con aviso", "Com aviso",
        "Este canal no está disponible", "Este canal não está disponível",
        "Probamos todas sus opciones sin éxito.", "Tentamos todas as opções sem sucesso.",
        "Agregado a favoritos", "Adicionado aos favoritos", "Quitado de favoritos", "Removido dos favoritos",
        "Este canal solo tiene una opción", "Este canal só tem uma opção",
        "Probando opción {n} de {t}", "Tentando opção {n} de {t}",
        "No hay canal anterior", "Não há canal anterior",
        "Este programa ya empezó", "Este programa já começou",
        "Te avisaré cuando empiece", "Vou avisar quando começar",
        "Aviso eliminado", "Aviso removido",
        "Está por empezar", "Vai começar",
        "Ver ahora", "Assistir agora", "Cerrar", "Fechar",
        "Salir", "Sair", "Cancelar", "Cancelar", "¿Salir de TV?", "Sair da TV?",
        "Lista de canales (M3U)", "Lista de canais (M3U)",
        "Guía de programación (EPG)", "Guia de programação (EPG)",
        "Clave de TMDB", "Chave do TMDB",
        "Formato de hora", "Formato de hora",
        "Actualizar lista y guía ahora", "Atualizar lista e guia agora",
        "Borrar vistos recientemente", "Apagar vistos recentemente",
        "Pega la dirección completa de tu lista. Puede terminar en .m3u, .m3u8 o no tener extensión.", "Cole o endereço completo da sua lista. Pode terminar em .m3u, .m3u8 ou não ter extensão.",
        "Opcional. Si la dejas vacía se usa la guía que indica tu lista. Puedes poner varias separadas por comas.", "Opcional. Se ficar vazio, usa o guia indicado pela lista. Você pode pôr vários separados por vírgula.",
        "Opcional. Con una clave de themoviedb.org se muestran pósters de lo que viste.", "Opcional. Com uma chave do themoviedb.org aparecem pôsteres do que você viu.",
        "Lista guardada", "Lista salva", "Guía guardada", "Guia salvo", "Clave guardada", "Chave salva",
        "Recibido desde tu teléfono", "Recebido do seu celular",
        "Escribir con el control", "Digitar com o controle", "Guardar", "Salvar", "Borrar", "Apagar",
        "Escríbelo desde tu teléfono", "Digite pelo celular",
        "Escanea el código con la cámara. Tu teléfono debe estar en la misma red Wi-Fi que la TV.", "Escaneie o código com a câmera. O celular deve estar na mesma rede Wi-Fi que a TV.",
        "Sin configurar", "Não configurado", "Automática (la de tu lista)", "Automático (o da sua lista)",
        "12 horas (8:30 p. m.)", "12 horas (8:30 PM)", "24 horas (20:30)", "24 horas (20:30)",
        "Actualizando lista…", "Atualizando lista…",
        "Descarga de nuevo tus canales y la programación", "Baixa de novo seus canais e a programação",
        "Limpia la fila de inicio", "Limpa a fileira do início",
        "Actualizando lista y guía", "Atualizando lista e guia",
        "Listo", "Pronto", "Elegir", "Escolher", "Cambiar", "Mudar", "Volver", "Voltar",
        "Estado", "Estado",
        "{n} canales en {g} grupos", "{n} canais em {g} grupos",
        "Aún no agregas una lista", "Você ainda não adicionou uma lista",
        "{n} canales con guía", "{n} canais com guia",
        "Sin guía todavía", "Sem guia ainda",
        "Guía actualizada hace {n} min", "Guia atualizado há {n} min",
        "Guía actualizada hace {n} h", "Guia atualizado há {n} h",
        "Lista", "Lista", "Guía", "Guia", "Versión {v}", "Versão {v}",
        "Sin conexión con la lista", "Sem conexão com a lista",
        "La dirección no es una lista M3U", "O endereço não é uma lista M3U",
        "La lista no tiene canales en vivo", "A lista não tem canais ao vivo",
        "Sin conexión con la guía", "Sem conexão com o guia",
        "La guía no coincide con tus canales", "O guia não corresponde aos seus canais",
        "Sin guía: agrega una en Ajustes", "Sem guia: adicione um em Ajustes",
        "Agregar a favoritos", "Adicionar aos favoritos", "Quitar de favoritos", "Remover dos favoritos",
        "Quitar aviso", "Remover aviso", "Descripción", "Descrição",
        "Lista de canales", "Lista de canais", "Ir a la guía", "Ir ao guia",
        "Canal anterior", "Canal anterior",
        "Elige un programa que no haya empezado con ◀ ▶", "Escolha um programa que não começou com ◀ ▶",
        "Escribe la dirección", "Digite o endereço",
        "Enviar a la TV", "Enviar para a TV", "Enviado a la TV", "Enviado para a TV",
        "Abre un campo en la TV para escribir aquí", "Abra um campo na TV para digitar aqui",
        "Ve a Ajustes en la TV y elige lo que quieres escribir.", "Vá em Ajustes na TV e escolha o que quer digitar.",
        "No se pudo enviar", "Não foi possível enviar",
        "Ya agregaste esta lista", "Você já adicionou esta lista"
    ]
end function

function Tf(s as string, a as object) as string
    out = Lg(s)
    for each k in a
        v = a[k]
        if not IsStr(v) then v = Str(v).Trim()
        out = out.Replace("{" + k + "}", v)
    end for
    return out
end function
