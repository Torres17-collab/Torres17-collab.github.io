const PRODUCTS = [
 {name:"Caolín MAX",category:"Línea Industrial",image:"img/caolin-max.png",alt:"Presentación de Caolín MAX",summary:"Caolín para requerimientos industriales. Consulta sus características y condiciones de suministro.",detail:"Solicita información técnica y disponibilidad para tu aplicación."},
 {name:"Talco industrial",category:"Línea Industrial",image:"img/talco-industrial.png",alt:"Presentación de talco industrial",summary:"Talco industrial para requerimientos de distintos procesos productivos.",detail:"Consulta las características, presentación y granulometría disponibles."},
 {name:"Cal-dolomita",category:"Línea agrícola",image:"img/cal-dolomita.png",alt:"Presentación de cal-dolomita",summary:"Producto de la línea agrícola de MOLMEX.",detail:"Solicita información sobre sus características y condiciones de suministro."}
];
const grid=document.querySelector("#product-grid");
const esc=s=>String(s).replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#039;"}[c]));
grid.innerHTML=PRODUCTS.map((p,i)=>`
<div class="col-12 col-md-6 col-xl-4 d-flex"><article class="product-card w-100">
 <div class="product-image-wrap"><span class="product-category${p.category==="Línea agrícola"?" product-category-agricola":""}">${esc(p.category)}</span>
 <img class="product-image" src="${esc(p.image)}" alt="${esc(p.alt)}" loading="lazy"
 onerror="this.closest('.product-image-wrap').classList.add('image-unavailable');this.remove()">
 <span class="image-fallback" aria-hidden="true">MOLMEX</span></div>
 <div class="product-content"><span class="product-number">PRODUCTO 0${i+1}</span><h3>${esc(p.name)}</h3>
 <p class="product-summary">${esc(p.summary)}</p><p class="product-details">${esc(p.detail)}</p>
 <a class="product-action" href="#" data-product="${esc(p.name)}">Consultar producto <span>→</span></a></div>
</article></div>`).join("");

const toggle=document.querySelector(".menu-toggle"),nav=document.querySelector("#main-nav");
toggle.addEventListener("click",()=>{const open=nav.classList.toggle("is-open");toggle.setAttribute("aria-expanded",String(open));toggle.setAttribute("aria-label",open?"Cerrar menú":"Abrir menú");});
nav.querySelectorAll("a").forEach(a=>a.addEventListener("click",()=>{nav.classList.remove("is-open");toggle.setAttribute("aria-expanded","false");toggle.setAttribute("aria-label","Abrir menú");}));
// Sustituir por el número comercial de MOLMEX con código de país, solo dígitos.
const WHATSAPP_NUMBER="51997337986";
function whatsapp(text){
 if(!/^\d{10,15}$/.test(WHATSAPP_NUMBER)){alert("WhatsApp aún no está configurado. Añade el número comercial de MOLMEX en js/scripts.js.");return;}
 window.open(`https://wa.me/${WHATSAPP_NUMBER}?text=${encodeURIComponent(text)}`,"_blank","noopener,noreferrer");
}
grid.querySelectorAll(".product-action").forEach(a=>a.addEventListener("click",e=>{
 e.preventDefault();
 whatsapp(`Hola, estoy interesado en el producto ${a.dataset.product}. ¿Podrían brindarme más información y una cotización?`);
}));
document.querySelector("#whatsapp-button").addEventListener("click",()=>whatsapp("Hola, MOLMEX. Deseo realizar una consulta comercial. ¿Podrían brindarme información sobre sus productos y cotizaciones?"));
document.querySelector("#current-year").textContent=new Date().getFullYear();

document.querySelectorAll("[data-dialog]").forEach(button=>{
 button.addEventListener("click",()=>{
  const dialog=document.getElementById(button.dataset.dialog);
  if(dialog) dialog.showModal();
 });
});
document.querySelectorAll("[data-close-dialog]").forEach(button=>{
 button.addEventListener("click",()=>button.closest("dialog").close());
});
document.querySelectorAll("dialog.legal-dialog").forEach(dialog=>{
 dialog.addEventListener("click",event=>{
  if(event.target===dialog) dialog.close();
 });
});
