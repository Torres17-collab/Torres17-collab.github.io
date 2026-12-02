/* =========================================================
   JAVA COFFEE - login.js
   Envía el correo y la contraseña a POST /api/login.php como JSON:
   { "correo": "...", "contrasena": "..." }
   - No simula un inicio de sesión exitoso.
   - No guarda contraseñas en localStorage.
   - La sesión la controla el backend (cookie de PHP).
   Usa de app.js: llamarApi, esExito, mensajeError
   ========================================================= */

// Icono de ojo: muestra u oculta la contraseña
function mostrarOcultarClave() {
  var campo = document.getElementById("clave");
  var boton = document.getElementById("botonOjo");

  if (campo.type === "password") {
    campo.type = "text";
    boton.innerHTML = "&#128584;"; // mono con los ojos tapados
  } else {
    campo.type = "password";
    boton.innerHTML = "&#128065;"; // ojo
  }
}

// Se llama desde el formulario: onsubmit="return iniciarSesion()"
function iniciarSesion() {
  var correo = document.getElementById("correo").value.trim();
  var clave = document.getElementById("clave").value;
  var boton = document.getElementById("botonLogin");

  var patronCorreo = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

  if (!patronCorreo.test(correo)) {
    alert("Escribe un correo válido, por ejemplo nombre@correo.com.");
    return false;
  }
  if (clave.length === 0) {
    alert("Escribe tu contraseña.");
    return false;
  }

  boton.disabled = true;
  boton.innerHTML = "Ingresando...";

  llamarApi("POST", "login.php", { correo: correo, contrasena: clave }, procesarLogin);

  return false; // evita que el formulario recargue la página
}

// PROCESA LA RESPUESTA DEL BACKEND.
// Ejemplo esperado: { "exito": true } o { "exito": false, "mensaje": "Credenciales incorrectas" }
function procesarLogin(estado, respuesta) {
  var boton = document.getElementById("botonLogin");
  boton.disabled = false;
  boton.innerHTML = "Iniciar sesión";

  if (estado === 0) {
    alert("No hay conexión con el servidor. Inténtalo más tarde.");
  } else if (esExito(estado, respuesta)) {
    alert("Inicio de sesión correcto.");
    window.location.href = "index.html";
  } else if (estado === 401) {
    alert(mensajeError(respuesta, "Correo o contraseña incorrectos."));
  } else {
    alert(mensajeError(respuesta, "No se pudo iniciar sesión. Inténtalo de nuevo."));
  }
}
