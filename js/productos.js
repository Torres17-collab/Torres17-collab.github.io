/* =========================================================
   JAVA COFFEE - productos.js
   Pide los productos a GET /api/productos.php y los muestra en:
   - "Productos destacados" (los 4 primeros)
   - "Catálogo" (con filtro por categoría y buscador)
   Usa de app.js: llamarApi, escaparHtml, MONEDA
   Campos esperados de cada producto: cod_producto, nom_producto,
   descripcion_producto, precio_unitario, stock_actual, stock_minimo,
   disponible, cod_categoria y nom_categoria (nombre de la categoría).
   ========================================================= */

var todosLosProductos = [];
var categorias = [];
var categoriaActual = "Todas";

// Quita tildes y mayúsculas para comparar textos ("cafe" encuentra "Café")
function normalizar(texto) {
  return String(texto === null || texto === undefined ? "" : texto)
    .normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();
}

// "Frappé de Café" -> "frappe-de-cafe" (nombre del archivo de imagen)
function nombreArchivo(texto) {
  return normalizar(texto).replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "");
}

// Si la imagen no existe, se muestra un icono de taza
function imagenFalla(imagen) {
  imagen.parentNode.innerHTML = "&#9749;";
}

// Devuelve [clase, texto] según el stock del producto
function estadoProducto(p) {
  var stock = Number(p.stock_actual);
  var minimo = Number(p.stock_minimo);
  if (p.stock_actual !== undefined && p.stock_actual !== null && !isNaN(stock)) {
    if (stock <= 0) return ["estado-agotado", "Agotado"];
    if (!isNaN(minimo) && stock <= minimo) return ["estado-poco", "Pocas unidades"];
  }
  return ["", "Disponible"];
}

// Arma el HTML de una tarjeta de producto
function crearTarjeta(p) {
  var estado = estadoProducto(p);
  var precio = Number(p.precio_unitario);
  var textoPrecio = isNaN(precio) ? "" : MONEDA + " " + precio.toFixed(2);
  var html = "";

  html += '<div class="col-12 col-sm-6 col-lg-3">';
  html += '  <div class="tarjeta">';
  html += '    <div class="tarjeta-img"><img src="img/productos/' + nombreArchivo(p.nom_producto) + '.jpg" alt="' + escaparHtml(p.nom_producto) + '" loading="lazy" onerror="imagenFalla(this)"></div>';
  html += '    <div class="tarjeta-cuerpo">';
  if (p.nom_categoria) {
    html += '      <span class="tarjeta-categoria">' + escaparHtml(p.nom_categoria) + '</span>';
  }
  html += '      <h3 class="tarjeta-titulo">' + escaparHtml(p.nom_producto) + '</h3>';
  html += '      <p class="tarjeta-desc">' + escaparHtml(p.descripcion_producto) + '</p>';
  html += '      <div class="tarjeta-pie">';
  html += '        <span class="precio">' + textoPrecio + '</span>';
  html += '        <span class="estado ' + estado[0] + '">' + estado[1] + '</span>';
  html += '      </div>';
  html += '    </div>';
  html += '  </div>';
  html += '</div>';
  return html;
}

// Pide los productos al backend
function cargarProductos() {
  var mensajeCarga = '<p class="mensaje-carga">Cargando productos...</p>';
  document.getElementById("destacados").innerHTML = mensajeCarga;
  document.getElementById("listaProductos").innerHTML = mensajeCarga;

  llamarApi("GET", "productos.php", null, function (estado, respuesta) {
    var lista = null;

    if (respuesta !== null) {
      if (Array.isArray(respuesta)) lista = respuesta;
      else if (Array.isArray(respuesta.productos)) lista = respuesta.productos;
      else if (Array.isArray(respuesta.data)) lista = respuesta.data;
    }

    if (estado !== 200 || lista === null) {
      mostrarErrorProductos(estado);
      return;
    }

    // Los productos con disponible = 'N' no se muestran al público
    todosLosProductos = [];
    for (var i = 0; i < lista.length; i++) {
      if (String(lista[i].disponible).toUpperCase() !== "N") {
        todosLosProductos.push(lista[i]);
      }
    }

    crearFiltros();
    mostrarDestacados();
    filtrarProductos();
  });
}

function mostrarErrorProductos(estado) {
  var texto = "No pudimos cargar los productos. Revisa que el servidor esté activo.";
  if (estado !== 0) texto = "El servidor respondió con un error (código " + estado + ").";

  var html = '<div class="mensaje-carga mensaje-error"><p>' + texto + '</p>';
  html += '<button type="button" class="btn-contorno btn-sm" onclick="cargarProductos()">Reintentar</button></div>';
  document.getElementById("destacados").innerHTML = html;
  document.getElementById("listaProductos").innerHTML = html;
  document.getElementById("contador").innerHTML = "";
}

// Los 4 primeros productos
function mostrarDestacados() {
  var html = "";
  for (var i = 0; i < todosLosProductos.length && i < 4; i++) {
    html += crearTarjeta(todosLosProductos[i]);
  }
  if (html === "") {
    html = '<p class="mensaje-carga">Todavía no hay productos disponibles.</p>';
  }
  document.getElementById("destacados").innerHTML = html;
}

// Botones de categoría (salen de los nombres que llegan en los productos)
function crearFiltros() {
  categorias = ["Todas"];
  for (var i = 0; i < todosLosProductos.length; i++) {
    var nombre = todosLosProductos[i].nom_categoria;
    if (nombre && categorias.indexOf(nombre) === -1) {
      categorias.push(nombre);
    }
  }

  var html = "";
  for (var j = 0; j < categorias.length; j++) {
    var clase = categorias[j] === categoriaActual ? "filtro activo" : "filtro";
    html += '<button type="button" class="' + clase + '" onclick="elegirCategoria(' + j + ')">' + escaparHtml(categorias[j]) + '</button>';
  }
  document.getElementById("filtros").innerHTML = html;
}

function elegirCategoria(posicion) {
  categoriaActual = categorias[posicion];
  crearFiltros();
  filtrarProductos();
}

// Aplica categoría + búsqueda y dibuja las tarjetas
function filtrarProductos() {
  var busqueda = normalizar(document.getElementById("buscador").value);
  var html = "";
  var cantidad = 0;

  for (var i = 0; i < todosLosProductos.length; i++) {
    var p = todosLosProductos[i];
    var coincideCategoria = categoriaActual === "Todas" || p.nom_categoria === categoriaActual;
    var coincideTexto = normalizar(p.nom_producto + " " + p.descripcion_producto).indexOf(busqueda) !== -1;

    if (coincideCategoria && coincideTexto) {
      html += crearTarjeta(p);
      cantidad++;
    }
  }

  if (cantidad === 0) {
    html = '<p class="mensaje-carga">No encontramos productos con esos criterios.</p>';
  }
  document.getElementById("listaProductos").innerHTML = html;
  document.getElementById("contador").innerHTML = cantidad + (cantidad === 1 ? " producto" : " productos");
}

// Al abrir la página
cargarProductos();
