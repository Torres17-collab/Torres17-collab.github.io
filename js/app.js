/* =========================================================
   JAVA COFFEE - app.js
   Código compartido por index.html y login.html:
   - Dirección del backend (API_URL)
   - Función para hablar con el backend
   - Cerrar sesión
   - Formulario de contacto
   ========================================================= */

// Cuando publiques el backend, cambia SOLO esta línea.
var API_URL = "http://localhost/cafeteria-api/api";

// Símbolo de moneda de los precios
var MONEDA = "S/";

// Llama al backend (XMLHttpRequest).
// metodo: "GET" o "POST", archivo: "productos.php", datos: objeto o null
// alTerminar(estado, respuesta): estado 0 significa que no hubo conexión
function llamarApi(metodo, archivo, datos, alTerminar) {
  var xhr = new XMLHttpRequest();
  xhr.open(metodo, API_URL + "/" + archivo, true);
  xhr.withCredentials = true; // envía la cookie de sesión de PHP
  xhr.setRequestHeader("Accept", "application/json");
  if (datos) {
    xhr.setRequestHeader("Content-Type", "application/json");
  }

  xhr.onload = function () {
    var respuesta = null;
    try {
      respuesta = JSON.parse(xhr.responseText);
    } catch (e) {
      respuesta = null;
    }
    alTerminar(xhr.status, respuesta);
  };

  xhr.onerror = function () {
    alTerminar(0, null);
  };

  if (datos) {
    xhr.send(JSON.stringify(datos));
  } else {
    xhr.send();
  }
}

// Dice si el backend respondió bien.
// Ajusta esta función al JSON que devuelva tu PHP, por ejemplo: { "exito": true }
function esExito(estado, respuesta) {
  if (estado < 200 || estado >= 300) return false;
  if (respuesta === null) return false;
  return respuesta.exito === true || respuesta.success === true;
}

// Saca el mensaje de error que mande el backend (o usa uno por defecto)
function mensajeError(respuesta, porDefecto) {
  if (respuesta !== null) {
    if (respuesta.mensaje) return respuesta.mensaje;
    if (respuesta.message) return respuesta.message;
    if (respuesta.error) return respuesta.error;
  }
  return porDefecto;
}

// Evita que el texto de la base de datos se interprete como HTML
function escaparHtml(texto) {
  return String(texto === null || texto === undefined ? "" : texto)
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

/* ---------- CERRAR SESIÓN ---------- */
function cerrarSesion() {
  llamarApi("POST", "logout.php", null, function (estado, respuesta) {
    if (estado === 0) {
      alert("No hay conexión con el servidor. Inténtalo más tarde.");
    } else if (estado >= 200 && estado < 300) {
      alert("Sesión cerrada correctamente.");
      window.location.href = "login.html";
    } else {
      alert("No se pudo cerrar la sesión. Inténtalo de nuevo.");
    }
  });
}

/* ---------- FORMULARIO DE CONTACTO ---------- */
// Se llama desde el formulario: onsubmit="return enviarContacto()"
function enviarContacto() {
  var nombre = document.getElementById("cNombre").value.trim();
  var correo = document.getElementById("cCorreo").value.trim();
  var telefono = document.getElementById("cTelefono").value.trim();
  var mensaje = document.getElementById("cMensaje").value.trim();
  var boton = document.getElementById("cBoton");

  var patronCorreo = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  var patronTelefono = /^[0-9+\s-]{7,15}$/;

  if (nombre.length < 2) {
    alert("Escribe tu nombre (mínimo 2 caracteres).");
    return false;
  }
  if (!patronCorreo.test(correo)) {
    alert("Escribe un correo válido, por ejemplo nombre@correo.com.");
    return false;
  }
  if (!patronTelefono.test(telefono)) {
    alert("Escribe un teléfono de 7 a 15 dígitos.");
    return false;
  }
  if (mensaje.length < 10) {
    alert("El mensaje debe tener al menos 10 caracteres.");
    return false;
  }

  var datos = { nombre: nombre, correo: correo, telefono: telefono, mensaje: mensaje };

  boton.disabled = true;
  boton.innerHTML = "Enviando...";

  llamarApi("POST", "contacto.php", datos, function (estado, respuesta) {
    boton.disabled = false;
    boton.innerHTML = "Enviar mensaje";

    if (estado === 0) {
      alert("No hay conexión con el servidor. Inténtalo más tarde.");
    } else if (esExito(estado, respuesta)) {
      alert("Gracias por escribirnos. Recibimos tu mensaje.");
      document.getElementById("formContacto").reset();
    } else {
      alert(mensajeError(respuesta, "No se pudo enviar el mensaje. Inténtalo de nuevo."));
    }
  });

  return false; // evita que el formulario recargue la página
}

/* ---------- AÑO DEL FOOTER ---------- */
var elementoAnio = document.getElementById("anio");
if (elementoAnio) {
  elementoAnio.innerHTML = new Date().getFullYear();
}
