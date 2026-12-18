<%
'==============================================================================
' WhatsApp - MODO SIMULACION
' Los datos viven en la sesion del usuario (no toca la base de datos).
'   Session("WSP_C") arreglo (3, n): 0 id, 1 nombre, 2 telefono, 3 no leidos
'   Session("WSP_M") arreglo (4, n): 0 id, 1 contactoId, 2 dir (in / out / p = respuesta pendiente), 3 texto, 4 fecha
' Para conectar la API real de WhatsApp se reemplazan estas funciones
' (y WSP_Mensajes_XHR.asp), sin tocar la pantalla.
'==============================================================================

Function WSP_Respuestas()
	WSP_Respuestas = Array( _
		"Perfecto, gracias!", _
		ChrW(191) & "A qu" & ChrW(233) & " hora llega el env" & ChrW(237) & "o?", _
		"Ok, quedo atento.", _
		"No estoy en casa, " & ChrW(191) & "pueden dejarlo en porter" & ChrW(237) & "a?", _
		"Recibido.", _
		ChrW(191) & "Me pas" & ChrW(225) & "s el n" & ChrW(250) & "mero de gu" & ChrW(237) & "a?", _
		"Dale, lo espero ma" & ChrW(241) & "ana.", _
		ChrW(191) & "Se puede reprogramar para el lunes?", _
		"Ya lo recib" & ChrW(237) & ", muchas gracias.", _
		ChrW(191) & "Hasta qu" & ChrW(233) & " hora pasan hoy?", _
		"Cambi" & ChrW(233) & " el domicilio de entrega, " & ChrW(191) & "lo pueden actualizar?", _
		"Genial, buen d" & ChrW(237) & "a!" _
	)
End Function

Function WSP_RespuestaRandom()
	Dim r
	r = WSP_Respuestas()
	WSP_RespuestaRandom = r(Int(Rnd * (UBound(r) + 1)))
End Function

Sub WSP_Init()
	Dim c, m
	if IsArray(Session("WSP_C")) and IsArray(Session("WSP_M")) then exit sub

	ReDim c(3, 2)
	c(0,0) = 1 : c(1,0) = "Juan P" & ChrW(233) & "rez" : c(2,0) = "+54 9 11 5555-1234" : c(3,0) = 1
	c(0,1) = 2 : c(1,1) = "Mar" & ChrW(237) & "a G" & ChrW(243) & "mez" : c(2,1) = "+54 9 11 4444-9876" : c(3,1) = 1
	c(0,2) = 3 : c(1,2) = "Dep" & ChrW(243) & "sito Norte" : c(2,2) = "+54 9 11 3333-2211" : c(3,2) = 1

	ReDim m(4, 3)
	m(0,0) = 4 : m(1,0) = 3 : m(2,0) = "in"  : m(3,0) = "Ya cargamos la hoja de ruta." : m(4,0) = DateAdd("n", -95, Now)
	m(0,1) = 5 : m(1,1) = 2 : m(2,1) = "out" : m(3,1) = "Su env" & ChrW(237) & "o G-00451 est" & ChrW(225) & " en camino." : m(4,1) = DateAdd("n", -40, Now)
	m(0,2) = 6 : m(1,2) = 2 : m(2,2) = "in"  : m(3,2) = "Genial, gracias" : m(4,2) = DateAdd("n", -39, Now)
	m(0,3) = 7 : m(1,3) = 1 : m(2,3) = "in"  : m(3,3) = "Hola, " & ChrW(191) & "mi paquete sale hoy?" : m(4,3) = DateAdd("n", -5, Now)

	Session("WSP_C") = c
	Session("WSP_M") = m
	Session("WSP_SigID") = 8
	Session("WSP_UltRandom") = Now
End Sub

Function WSP_NuevoID()
	WSP_NuevoID = CLng(Session("WSP_SigID"))
	Session("WSP_SigID") = WSP_NuevoID + 1
End Function

Function WSP_IdxContacto(cid)
	Dim c, i
	WSP_IdxContacto = -1
	c = Session("WSP_C")
	for i = 0 to UBound(c, 2)
		if CLng(c(0, i)) = CLng(cid) then WSP_IdxContacto = i : exit for
	next
End Function

Function WSP_AgregarMsg(cid, dir, texto, fecha)
	Dim m, n, id
	m = Session("WSP_M")
	n = UBound(m, 2) + 1
	ReDim Preserve m(4, n)
	id = WSP_NuevoID()
	m(0, n) = id : m(1, n) = CLng(cid) : m(2, n) = dir : m(3, n) = texto : m(4, n) = fecha
	Session("WSP_M") = m
	WSP_AgregarMsg = id
End Function

Function WSP_AgregarContacto(nombre, telefono)
	Dim c, n, id
	c = Session("WSP_C")
	n = UBound(c, 2) + 1
	ReDim Preserve c(3, n)
	id = WSP_NuevoID()
	c(0, n) = id : c(1, n) = nombre : c(2, n) = telefono : c(3, n) = 0
	Session("WSP_C") = c
	WSP_AgregarContacto = id
End Function

Sub WSP_SumarNoLeido(cid, k)
	Dim c, i
	i = WSP_IdxContacto(cid)
	if i < 0 then exit sub
	c = Session("WSP_C")
	c(3, i) = CLng(c(3, i)) + k
	Session("WSP_C") = c
End Sub

Sub WSP_MarcarLeido(cid)
	Dim c, i
	i = WSP_IdxContacto(cid)
	if i < 0 then exit sub
	c = Session("WSP_C")
	if CLng(c(3, i)) <> 0 then
		c(3, i) = 0
		Session("WSP_C") = c
	end if
End Sub

Function WSP_TotalNoLeidos()
	Dim c, i, t
	t = 0
	if IsArray(Session("WSP_C")) then
		c = Session("WSP_C")
		for i = 0 to UBound(c, 2)
			t = t + CLng(c(3, i))
		next
	end if
	WSP_TotalNoLeidos = t
End Function

' Programa la respuesta automatica del contacto (llega en 2 a 4 segundos)
Sub WSP_ProgramarRespuesta(cid)
	WSP_AgregarMsg cid, "p", WSP_RespuestaRandom(), DateAdd("s", 2 + Int(Rnd * 3), Now)
End Sub

Function WSP_HayPendiente(cid)
	Dim m, i
	WSP_HayPendiente = false
	m = Session("WSP_M")
	for i = 0 to UBound(m, 2)
		if m(2, i) = "p" and CLng(m(1, i)) = CLng(cid) then WSP_HayPendiente = true : exit for
	next
End Function

' Entrega las respuestas vencidas y, cada tanto, un mensaje entrante de otro contacto
Sub WSP_Procesar(cidActual)
	Dim m, i, cambio, c, idx, intentos
	m = Session("WSP_M")
	cambio = false
	for i = 0 to UBound(m, 2)
		if m(2, i) = "p" then
			if Now >= m(4, i) then
				m(2, i) = "in" : m(4, i) = Now : cambio = true
				Session("WSP_M") = m
				if CLng(m(1, i)) <> CLng(cidActual) then WSP_SumarNoLeido m(1, i), 1
			end if
		end if
	next
	if cambio then Session("WSP_M") = m

	if DateDiff("s", Session("WSP_UltRandom"), Now) >= 25 then
		Session("WSP_UltRandom") = Now
		if Rnd < 0.6 then
			c = Session("WSP_C")
			if UBound(c, 2) >= 1 then
				intentos = 0
				do
					idx = Int(Rnd * (UBound(c, 2) + 1))
					intentos = intentos + 1
				loop while CLng(c(0, idx)) = CLng(cidActual) and intentos < 10
				if CLng(c(0, idx)) <> CLng(cidActual) then
					WSP_AgregarMsg c(0, idx), "in", WSP_RespuestaRandom(), Now
					WSP_SumarNoLeido c(0, idx), 1
				end if
			end if
		end if
	end if
End Sub

Function WSP_Hora(d)
	WSP_Hora = Right("0" & Hour(d), 2) & ":" & Right("0" & Minute(d), 2)
End Function

' Texto a JSON: todo lo que no es ASCII sale como \uXXXX (no depende del CodePage)
Function WSP_J(v)
	Dim s, i, ch, cd, r
	s = "" & v : r = ""
	for i = 1 to Len(s)
		ch = Mid(s, i, 1)
		cd = AscW(ch) : if cd < 0 then cd = cd + 65536
		if cd = 34 then
			r = r & "\"""
		elseif cd = 92 then
			r = r & "\\"
		elseif cd < 32 or cd > 126 or cd = 60 or cd = 62 or cd = 38 then
			r = r & "\u" & Right("000" & Hex(cd), 4)
		else
			r = r & ch
		end if
	next
	WSP_J = """" & r & """"
End Function

' Estado para la pantalla: contactos (ordenados por actividad) y mensajes nuevos del chat abierto
Function WSP_Estado(cid, ult)
	Dim c, m, i, j, n, orden(), clave(), tmp, ultTxt(), ultHora(), ultDir(), s, msgs
	c = Session("WSP_C")
	m = Session("WSP_M")
	n = UBound(c, 2)
	ReDim orden(n) : ReDim clave(n) : ReDim ultTxt(n) : ReDim ultHora(n) : ReDim ultDir(n)
	for i = 0 to n
		orden(i) = i : clave(i) = CLng(c(0, i)) : ultTxt(i) = "" : ultHora(i) = "" : ultDir(i) = ""
	next
	msgs = ""
	for j = 0 to UBound(m, 2)
		if m(2, j) <> "p" then
			for i = 0 to n
				if CLng(c(0, i)) = CLng(m(1, j)) then
					clave(i) = CLng(m(0, j)) : ultTxt(i) = m(3, j) : ultHora(i) = WSP_Hora(m(4, j)) : ultDir(i) = m(2, j)
					exit for
				end if
			next
			if CLng(m(1, j)) = CLng(cid) and CLng(m(0, j)) > CLng(ult) then
				if msgs <> "" then msgs = msgs & ","
				msgs = msgs & "[" & m(0, j) & "," & WSP_J(m(2, j)) & "," & WSP_J(m(3, j)) & "," & WSP_J(WSP_Hora(m(4, j))) & "]"
			end if
		end if
	next
	for i = 0 to n - 1
		for j = i + 1 to n
			if clave(orden(j)) > clave(orden(i)) then tmp = orden(i) : orden(i) = orden(j) : orden(j) = tmp
		next
	next
	s = ""
	for j = 0 to n
		i = orden(j)
		if s <> "" then s = s & ","
		s = s & "[" & c(0, i) & "," & WSP_J(c(1, i)) & "," & WSP_J(c(2, i)) & "," & c(3, i) & "," & WSP_J(ultTxt(i)) & "," & WSP_J(ultHora(i)) & "," & WSP_J(ultDir(i)) & "]"
	next
	WSP_Estado = "{""noLeidos"":" & WSP_TotalNoLeidos() & ",""escribiendo"":" & LCase(CStr(WSP_HayPendiente(cid))) & ",""actual"":" & CLng(cid) & ",""contactos"":[" & s & "],""mensajes"":[" & msgs & "]}"
End Function
%>
