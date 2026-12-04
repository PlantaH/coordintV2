<%
'==============================================================================
' CoordInt - Autenticación en dos pasos (TOTP, RFC 6238)
' Compatible con Google Authenticator, Microsoft Authenticator, Authy, 1Password…
'
' Configuración
'   TOTP_OBLIGATORIO = True  -> todo usuario sin autenticador vinculado debe
'                               vincularlo (escaneando un QR) en su próximo login.
'   TOTP_OBLIGATORIO = False -> sólo piden código los usuarios que ya lo tienen
'                               activado (TotpEnabled = 1).
'   Mientras no se ejecute SQL\2FA_Usuarios.sql (columnas inexistentes) el
'   login sigue funcionando como antes, sin segundo paso.
'
' Requisito: el reloj del servidor debe estar sincronizado (NTP); el código
' cambia cada 30 s y se acepta ±1 intervalo de tolerancia.
'==============================================================================
Const TOTP_OBLIGATORIO   = True
Const TOTP_EMISOR        = "CoordInt"
Const TOTP_MAX_INTENTOS  = 5      ' intentos de código antes de volver a pedir clave
Const TOTP_VENCE_SEG     = 300    ' segundos para completar el segundo paso

' ¿El recordset trae la columna indicada?
Function TOTP_CampoExiste(rs, nombre)
	Dim f
	TOTP_CampoExiste = False
	For Each f In rs.Fields
		If LCase(f.Name) = LCase(nombre) Then
			TOTP_CampoExiste = True
			Exit Function
		End If
	Next
End Function

' La base ya tiene las columnas de 2FA
Function TOTP_Disponible(rs)
	TOTP_Disponible = TOTP_CampoExiste(rs, "TotpSecret") And TOTP_CampoExiste(rs, "TotpEnabled")
End Function

' El usuario del recordset tiene el autenticador activado
Function TOTP_UsuarioActivo(rs)
	TOTP_UsuarioActivo = False
	If Not TOTP_Disponible(rs) Then Exit Function
	If IsNull(rs("TotpEnabled")) Then Exit Function
	If CBool(rs("TotpEnabled")) And Len(Trim("" & rs("TotpSecret"))) > 0 Then TOTP_UsuarioActivo = True
End Function

' Limpia el estado del segundo paso pendiente
Sub TOTP_LimpiarPendiente()
	Session.Contents.Remove("2FA_UID")
	Session.Contents.Remove("2FA_INICIO")
	Session.Contents.Remove("2FA_INTENTOS")
	Session.Contents.Remove("2FA_LAT")
	Session.Contents.Remove("2FA_LON")
	Session.Contents.Remove("2FA_SECRETO_NUEVO")
	Session.Contents.Remove("2FA_RECORDAR")
End Sub
%>
<script language="JScript" runat="server">
// ---------------------------------------------------------------------------
// Implementación TOTP en JScript puro (ES3: sin dependencias COM externas)
// ---------------------------------------------------------------------------
var TOTP_B32 = "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567";

function totp_b32Decode(s) {
	s = String(s).toUpperCase().replace(/[^A-Z2-7]/g, "");
	var bytes = [], buffer = 0, bits = 0, i, v;
	for (i = 0; i < s.length; i++) {
		v = TOTP_B32.indexOf(s.charAt(i));
		if (v < 0) continue;
		buffer = (buffer << 5) | v;
		bits += 5;
		if (bits >= 8) {
			bits -= 8;
			bytes.push((buffer >>> bits) & 0xFF);
		}
	}
	return bytes;
}

function totp_b32Encode(bytes) {
	var out = "", buffer = 0, bits = 0, i;
	for (i = 0; i < bytes.length; i++) {
		buffer = (buffer << 8) | bytes[i];
		bits += 8;
		while (bits >= 5) {
			bits -= 5;
			out += TOTP_B32.charAt((buffer >>> bits) & 31);
		}
	}
	if (bits > 0) out += TOTP_B32.charAt((buffer << (5 - bits)) & 31);
	return out;
}

function totp_rotl(x, n) { return (x << n) | (x >>> (32 - n)); }

function totp_sha1(msg) {
	var m = msg.slice(0), ml = msg.length * 8, i, j, t;
	m.push(0x80);
	while ((m.length % 64) !== 56) m.push(0);
	// longitud en bits (64 bits big-endian; los 32 altos son 0 para mensajes chicos)
	m.push(0, 0, 0, 0);
	m.push((ml >>> 24) & 0xFF, (ml >>> 16) & 0xFF, (ml >>> 8) & 0xFF, ml & 0xFF);

	var h0 = 0x67452301, h1 = 0xEFCDAB89, h2 = 0x98BADCFE, h3 = 0x10325476, h4 = 0xC3D2E1F0;
	var w = new Array(80), a, b, c, d, e, f, k;

	for (i = 0; i < m.length; i += 64) {
		for (j = 0; j < 16; j++) {
			w[j] = (m[i + j * 4] << 24) | (m[i + j * 4 + 1] << 16) | (m[i + j * 4 + 2] << 8) | m[i + j * 4 + 3];
		}
		for (j = 16; j < 80; j++) w[j] = totp_rotl(w[j - 3] ^ w[j - 8] ^ w[j - 14] ^ w[j - 16], 1);

		a = h0; b = h1; c = h2; d = h3; e = h4;
		for (j = 0; j < 80; j++) {
			if (j < 20)      { f = (b & c) | (~b & d);          k = 0x5A827999; }
			else if (j < 40) { f = b ^ c ^ d;                   k = 0x6ED9EBA1; }
			else if (j < 60) { f = (b & c) | (b & d) | (c & d); k = 0x8F1BBCDC; }
			else             { f = b ^ c ^ d;                   k = 0xCA62C1D6; }
			t = (totp_rotl(a, 5) + f + e + k + w[j]) | 0;
			e = d; d = c; c = totp_rotl(b, 30); b = a; a = t;
		}
		h0 = (h0 + a) | 0; h1 = (h1 + b) | 0; h2 = (h2 + c) | 0; h3 = (h3 + d) | 0; h4 = (h4 + e) | 0;
	}

	var hs = [h0, h1, h2, h3, h4], out = [];
	for (i = 0; i < 5; i++) out.push((hs[i] >>> 24) & 0xFF, (hs[i] >>> 16) & 0xFF, (hs[i] >>> 8) & 0xFF, hs[i] & 0xFF);
	return out;
}

function totp_hmacSha1(key, msg) {
	var i, ipad = [], opad = [];
	if (key.length > 64) key = totp_sha1(key);
	for (i = 0; i < 64; i++) {
		var kb = i < key.length ? key[i] : 0;
		ipad.push(kb ^ 0x36);
		opad.push(kb ^ 0x5C);
	}
	return totp_sha1(opad.concat(totp_sha1(ipad.concat(msg))));
}

// Código de 6 dígitos para un paso (contador) dado
function totp_codigoParaPaso(keyBytes, paso) {
	var msg = [0, 0, 0, 0, 0, 0, 0, 0], i, n = paso;
	for (i = 7; i >= 0; i--) { msg[i] = n & 0xFF; n = Math.floor(n / 256); }
	var h = totp_hmacSha1(keyBytes, msg);
	var off = h[19] & 0x0F;
	var bin = ((h[off] & 0x7F) << 24) | (h[off + 1] << 16) | (h[off + 2] << 8) | h[off + 3];
	var code = String(bin % 1000000);
	while (code.length < 6) code = "0" + code;
	return code;
}

function totp_pasoActual() {
	return Math.floor(new Date().getTime() / 1000 / 30);
}

// Comparación en tiempo constante
function totp_iguales(a, b) {
	if (a.length !== b.length) return false;
	var r = 0, i;
	for (i = 0; i < a.length; i++) r |= a.charCodeAt(i) ^ b.charCodeAt(i);
	return r === 0;
}

// Devuelve el paso validado (número) o -1 si el código es incorrecto.
// ultimoPaso: último paso aceptado para ese usuario (evita reutilizar un código).
function TOTP_Verificar(secreto, codigo, ultimoPaso) {
	codigo = String(codigo).replace(/\D/g, "");
	if (codigo.length !== 6) return -1;
	var key = totp_b32Decode(secreto);
	if (key.length < 10) return -1;
	var ultimo = parseInt(ultimoPaso, 10);
	if (isNaN(ultimo)) ultimo = -1;
	var actual = totp_pasoActual(), d, p;
	for (d = -1; d <= 1; d++) {
		p = actual + d;
		if (p <= ultimo) continue;
		if (totp_iguales(totp_codigoParaPaso(key, p), codigo)) return p;
	}
	return -1;
}

// Genera un secreto aleatorio de 160 bits en Base32 (32 caracteres)
function TOTP_GenerarSecreto() {
	var hex = "", g, i, tl;
	try {
		tl = Server.CreateObject("Scriptlet.TypeLib");
		while (hex.length < 40) {
			// GUID v4 = CryptGenRandom; se descartan el nibble de versión y el de variante
			g = String(tl.Guid).replace(/[^0-9A-Fa-f]/g, "");
			hex += g.substr(0, 12) + g.substr(13, 3) + g.substr(17, 15);
			tl = Server.CreateObject("Scriptlet.TypeLib");
		}
	} catch (e) {
		hex = "";
	}
	var bytes = [];
	if (hex.length >= 40) {
		for (i = 0; i < 20; i++) bytes.push(parseInt(hex.substr(i * 2, 2), 16));
	} else {
		// Respaldo (no debería ocurrir en IIS estándar)
		for (i = 0; i < 20; i++) bytes.push(Math.floor(Math.random() * 256));
	}
	return totp_b32Encode(bytes);
}

// URI otpauth:// para el código QR
function TOTP_UriOtpauth(secreto, cuenta, emisor) {
	var label = encodeURIComponent(emisor) + ":" + encodeURIComponent(cuenta);
	return "otpauth://totp/" + label + "?secret=" + secreto +
		"&issuer=" + encodeURIComponent(emisor) + "&algorithm=SHA1&digits=6&period=30";
}

// Secreto agrupado de a 4 para mostrar en pantalla (carga manual)
function TOTP_Formatear(secreto) {
	return String(secreto).replace(/(.{4})/g, "$1 ").replace(/\s+$/, "");
}
</script>
