# encoding: utf-8
#
# Generador del sitio del Dr. Daniel Cardona.
# Uso:  ruby build.rb   → escribe las páginas en ./sitio (la carpeta que se publica)
# Los enlaces internos son relativos, así funciona igual en GitHub Pages
# (usuario.github.io/repo/) y en el dominio definitivo.
# Compatible con el Ruby 2.6 que trae el Mac.

require "json"
require "fileutils"
require_relative "servicios"

SITE = "https://drdanielcardona.com" # <-- dominio definitivo (pendiente de confirmar)
BASE = "/dr-daniel-cardona/"          # ruta en GitHub Pages; cambiar a "/" al conectar el dominio
OUT = File.join(__dir__, "sitio")
VERSION = Time.now.strftime("%Y%m%d%H%M")

WA = "573105302266"
WA_TXT = "+57 310 530 2266"
def wa_url(msg = "Hola Dr. Cardona, vi su página web y me gustaría agendar una valoración.")
  enc = msg.each_char.map { |ch| ch =~ /[A-Za-z0-9\-_.~]/ ? ch : ch.bytes.map { |b| "%%%02X" % b }.join }.join
  "https://wa.me/#{WA}?text=#{enc}"
end
IG = "https://www.instagram.com/dr.danielcardona/"
ADDRESS = "Edificio Pluss 127, Usaquén, Bogotá"
CONSULTA = "Consulta presencial o virtual: $350.000 COP · pacientes del exterior: 100 USD"
MAPS = "https://www.google.com/maps/search/?api=1&query=Edificio+Pluss+127+Bogota"

# ---------------------------------------------------------------- íconos
ARROW = '<svg class="ic" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" aria-hidden="true"><path d="M4 12h16M14 6l6 6-6 6"/></svg>'
WA_ICON = '<svg class="ic" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M12 2a10 10 0 0 0-8.6 15.1L2 22l5-1.3A10 10 0 1 0 12 2Zm0 18.2a8.2 8.2 0 0 1-4.2-1.2l-.3-.2-3 .8.8-2.9-.2-.3A8.2 8.2 0 1 1 12 20.2Zm4.5-6.1c-.2-.1-1.5-.7-1.7-.8-.2-.1-.4-.1-.6.1l-.8 1c-.1.2-.3.2-.5.1a6.7 6.7 0 0 1-3.3-2.9c-.3-.4.3-.4.7-1.3.1-.2 0-.3 0-.4l-.8-1.8c-.2-.5-.4-.4-.6-.4h-.5a1 1 0 0 0-.7.3 3 3 0 0 0-.9 2.2 5.2 5.2 0 0 0 1.1 2.7 11.8 11.8 0 0 0 4.5 4c1.7.7 2.3.8 3.2.6.5-.1 1.5-.6 1.7-1.2.2-.6.2-1.1.2-1.2-.1-.1-.3-.2-.5-.3Z"/></svg>'

# ---------------------------------------------------------------- datos
NAV = [
  ["lipedema/", "Lipedema"],
  ["cirugia-corporal/", "Cirugía corporal"],
  ["resultados/", "Resultados"],
  ["dr-daniel-cardona/", "El doctor"],
  ["contacto/", "Contacto"],
]

# Respuestas tomadas de su landing actual (drdanielcardona.com/lipedema/es)
FAQ = [
  ["¿Soy candidata/o para cirugía de lipedema?",
   "La candidatura se determina en la valoración inicial. Evaluamos el grado de lipedema, tu salud general, objetivos y expectativas. No todos los casos requieren cirugía; algunos se manejan con terapia conservadora."],
  ["¿Qué incluye la valoración inicial?",
   "Historia clínica completa, examen físico detallado, explicación del diagnóstico, revisión de opciones terapéuticas (conservadoras y/o quirúrgicas), respuesta a todas tus dudas y entrega de un plan personalizado."],
  ["¿Cómo es el plan integral, antes y después de la cirugía?",
   "Antes: preparación con indicaciones claras, coordinación de estudios si aplica y educación sobre el procedimiento. Después: controles programados, terapia física (drenaje, compresión), indicaciones de cuidado y optimización continua."],
  ["¿Atiende pacientes internacionales?",
   "Sí. Coordinamos por WhatsApp la valoración, el cronograma de estancia recomendado, las indicaciones antes del viaje y el seguimiento remoto después del procedimiento."],
  ["¿Dónde es la consulta y cómo agendo?",
   "La consulta es en Bogotá (Edificio Pluss 127, Usaquén) o virtual. Escribe por WhatsApp con tu nombre, ciudad o país y motivo de consulta; el equipo te responde para coordinar la fecha."],
  ["¿Cuánto cuesta la consulta?",
   "La valoración presencial o virtual cuesta $350.000 COP. Para pacientes del exterior, 100 USD."],
]

STEPS = [
  ["Valoración y selección", "Diagnóstico clínico preciso y evaluación de criterios médicos para saber si la cirugía es para ti."],
  ["Educación del paciente", "Qué es el lipedema, qué opciones tienes y qué expectativas son realistas, explicado con claridad."],
  ["Plan integral personalizado", "Componente quirúrgico cuando aplica, más el componente conservador que lo acompaña."],
  ["Soporte terapéutico", "Coordinación con drenaje linfático, compresión, presoterapia y hábitos."],
  ["Seguimiento médico", "Controles programados durante un año y ajustes del plan según tu evolución."],
]

# Casos antes / después (sitio/assets/img/resultados).
# Si existe <base>.jpg es una foto que ya trae el antes y el después; si no, se usa
# el par <base>-antes.jpg / <base>-despues.jpg con el deslizador.
CASES = {
  lipedema: [
    ["lipedema-frente-1", "Lipedema de piernas · vista frontal"],
    ["lipedema-lateral-1", "Lipedema de piernas · vista lateral"],
    ["lipedema-posterior-1", "Lipedema de piernas · vista posterior"],
    ["lipedema-frente-2", "Lipedema de piernas · vista frontal"],
    ["lipedema-lateral-2", "Lipedema de piernas · vista lateral"],
    ["lipedema-posterior-2", "Lipedema de piernas · vista posterior"],
    ["lipedema-lateral-3", "Lipedema de piernas · vista lateral"],
    ["lipedema-posterior-3-meses", "Lipedema de piernas · 3 meses después"],
    ["lipedema-lateral-4", "Lipedema de piernas · vista lateral"],
  ],
  brazos: [
    ["brazos-caso1", "Contorno de brazos"],
    ["brazos-caso2", "Contorno de brazos"],
  ],
  mamoplastia: [
    ["mamoplastia-frente-1", "Mamoplastia · vista frontal"],
    ["mamoplastia-lateral-1", "Mamoplastia · vista lateral"],
    ["mamoplastia-frente-2", "Mamoplastia · vista frontal"],
    ["mamoplastia-lateral-2", "Mamoplastia · vista lateral"],
    ["mamoplastia-frente-3", "Mamoplastia · vista frontal"],
  ],
  mommy: [
    ["abdomen-mamas-frente", "Abdomen y mamas · vista frontal"],
    ["abdomen-mamas-lateral", "Abdomen y mamas · vista lateral"],
  ],
}

# Cirugía corporal. Textos generales marcados como provisionales
# hasta que el doctor los valide (ver pendientes.md).
SURGERIES = [
  { slug: "lipoescultura-vaser", menu: "Contorno de abdomen, cintura y espalda", name: "Lipoescultura VASER",
    short: "Retira grasa localizada y define el contorno del abdomen, cintura, espalda y piernas.",
    title: "Lipoescultura VASER en Bogotá",
    desc: "Lipoescultura VASER con el Dr. Daniel Cardona, cirujano plástico en Bogotá. Contorno corporal con valoración personalizada y seguimiento.",
    intro: "La lipoescultura retira grasa localizada que no cede con dieta ni ejercicio y redefine el contorno del cuerpo. Con tecnología VASER, la energía de ultrasonido ayuda a emulsificar la grasa antes de extraerla.",
    for: ["Grasa localizada en abdomen, cintura, espalda, brazos o piernas", "Peso estable y expectativas realistas", "Buscas definición y proporción, no bajar de peso"],
    zones: "Abdomen · cintura · espalda · flancos · brazos · muslos",
    photo: "lipedema-tejido-extraido.jpg", photo_alt: "Grasa extraída en una cirugía del Dr. Daniel Cardona" },
  { slug: "mamoplastia", menu: "Aumento, levantamiento o reducción", name: "Mamoplastia",
    short: "Aumento, levantamiento o reducción de mamas según tu anatomía y lo que buscas.",
    title: "Mamoplastia en Bogotá: aumento, pexia y reducción",
    seo: "Mamoplastia en Bogotá: aumento y pexia",
    desc: "Mamoplastia de aumento, levantamiento (pexia) o reducción con el Dr. Daniel Cardona, cirujano plástico en Bogotá.",
    intro: "La mamoplastia cambia el volumen, la forma o la posición de las mamas. En la valoración se define si conviene un aumento con implantes, un levantamiento (pexia), una reducción o una combinación.",
    for: ["Mamas con poco volumen o asimetría", "Caída de las mamas después de embarazos o cambios de peso", "Mamas grandes que causan dolor de espalda o molestias"],
    zones: "Aumento · pexia (levantamiento) · reducción · combinadas",
    photo: nil },
  { slug: "mommy-makeover", menu: "Abdomen y mamas después del embarazo", name: "Mommy makeover",
    short: "Combina procedimientos de abdomen, mamas y contorno para después de los embarazos.",
    title: "Mommy makeover en Bogotá",
    desc: "Mommy makeover con el Dr. Daniel Cardona en Bogotá: abdomen, mamas y contorno corporal en un plan quirúrgico después del embarazo.",
    intro: "El mommy makeover reúne en un mismo plan los procedimientos que más cambian después del embarazo y la lactancia: abdomen, mamas y contorno corporal.",
    for: ["Flacidez y exceso de piel en el abdomen", "Separación de los músculos abdominales (diástasis)", "Cambios en las mamas después de la lactancia"],
    zones: "Abdominoplastia · mamoplastia · lipoescultura",
    photo: nil },
  { slug: "brazos", menu: "Liposucción o braquioplastia", name: "Contorno de brazos",
    short: "Mejora el volumen y la forma de los brazos cuando hay grasa o flacidez.",
    title: "Cirugía de contorno de brazos en Bogotá",
    desc: "Contorno de brazos con el Dr. Daniel Cardona, cirujano plástico en Bogotá. Valoración para grasa localizada, lipedema de brazos o flacidez.",
    intro: "El volumen en los brazos puede deberse a grasa localizada, lipedema o exceso de piel. Por eso el primer paso es identificar la causa: de eso depende si conviene liposucción, una braquioplastia o un manejo combinado.",
    for: ["Grasa en brazos que no cede con ejercicio", "Lipedema que también afecta los brazos", "Flacidez después de bajar de peso"],
    zones: "Liposucción de brazos · braquioplastia",
    photo: nil },
]

# ---------------------------------------------------------------- helpers
def h(s)
  s.to_s.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;").gsub('"', "&quot;")
end

def wa_btn(label = "Agendar valoración", cls = "btn btn--primary", msg = nil)
  url = msg ? wa_url(msg) : wa_url
  %(<a class="#{cls}" href="#{h(url)}" target="_blank" rel="noopener" data-wa>#{WA_ICON}<span>#{label}</span></a>)
end

def provisional(txt = "PROVISIONAL: texto general por validar con el doctor")
  %(<p class="prov" role="note">#{txt}</p>)
end

def card(rel, base, label)
  if File.exist?(File.join(OUT, "assets/img/resultados/#{base}.jpg"))
    %(<figure class="result"><img src="#{rel}assets/img/resultados/#{base}.jpg" alt="#{h(label)}: antes y después" loading="lazy" width="900" height="1125"><figcaption>#{h(label)}</figcaption></figure>)
  else
    compare(rel, base, label)
  end
end

def compare(rel, base, label, sensitive = false)
  b = "#{rel}assets/img/resultados/#{base}"
  cls = sensitive ? "compare is-sensitive" : "compare"
  veil = sensitive ? %(<button class="veil" type="button"><span>Contenido médico</span><strong>Ver resultado</strong></button>) : ""
  <<~HTML
    <figure class="#{cls}" data-compare>
      <div class="compare__frame">
        <img src="#{b}-despues.jpg" alt="#{h(label)}, después" loading="lazy" width="825" height="1100">
        <div class="compare__before"><img src="#{b}-antes.jpg" alt="#{h(label)}, antes" loading="lazy" width="825" height="1100"></div>
        <span class="tag tag--l">Antes</span><span class="tag tag--r">Después</span>
        <span class="compare__handle" aria-hidden="true"></span>
        <input class="compare__range" type="range" min="0" max="100" value="50" aria-label="Deslizar para comparar antes y después: #{h(label)}">
        #{veil}
      </div>
      <figcaption>#{h(label)}</figcaption>
    </figure>
  HTML
end

def faq_html(items)
  items.map { |q, a| %(<details class="faq__item"><summary>#{h(q)}<span class="faq__icon" aria-hidden="true"></span></summary><p>#{h(a)}</p></details>) }.join("\n")
end

def steps_html(list, cls = "steps")
  %(<ol class="#{cls} reveal">#{list.map { |t, d| %(<li><h3>#{t}</h3><p>#{d}</p></li>) }.join("\n")}</ol>)
end

def surgery_rows(rel)
  SURGERIES.map { |s| %(<li><a href="#{rel}cirugia-corporal/#{s[:slug]}/"><span class="rows__name">#{s[:name]}</span><span class="rows__desc">#{s[:short]}</span>#{ARROW}</a></li>) }.join("\n")
end

def cta_band(title = "Da el primer paso con un diagnóstico claro", text = "Agenda tu valoración presencial en Bogotá o virtual desde cualquier ciudad o país.")
  <<~HTML
    <section class="cta">
      <div class="wrap cta__inner">
        <div>
          <p class="eyebrow eyebrow--light">Valoración</p>
          <h2>#{title}</h2>
          <p>#{text}</p>
        </div>
        <div class="cta__side">
          #{wa_btn("Escribir por WhatsApp", "btn btn--light")}
          <p class="cta__meta">#{CONSULTA}<br>#{ADDRESS}</p>
        </div>
      </div>
    </section>
  HTML
end

PAGE_LD = Hash.new { |hh, k| hh[k] = [] }

def faq_ld(items)
  { "@context" => "https://schema.org", "@type" => "FAQPage",
    "mainEntity" => items.map { |q, a| { "@type" => "Question", "name" => q, "acceptedAnswer" => { "@type" => "Answer", "text" => a } } } }
end

def procedure_ld(name, desc, path)
  { "@context" => "https://schema.org", "@type" => "MedicalProcedure", "name" => name, "description" => desc,
    "url" => "#{SITE}/#{path}", "procedureType" => "https://schema.org/SurgicalProcedure",
    "performer" => { "@type" => "Physician", "name" => "Dr. Daniel Cardona", "url" => "#{SITE}/dr-daniel-cardona/" } }
end

def crumb_names
  base = { "lipedema" => "Cirugía de lipedema", "cirugia-corporal" => "Cirugía corporal", "resultados" => "Resultados",
           "dr-daniel-cardona" => "El doctor", "contacto" => "Contacto" }
  SURGERIES.each { |x| base[x[:slug]] = x[:name] }
  base
end

def breadcrumb_ld(path)
  parts = path.split("/").reject(&:empty?)
  items = [{ "@type" => "ListItem", "position" => 1, "name" => "Inicio", "item" => "#{SITE}/" }]
  parts.each_with_index do |p, i|
    items << { "@type" => "ListItem", "position" => i + 2, "name" => crumb_names[p] || p, "item" => "#{SITE}/#{parts[0..i].join('/')}/" }
  end
  { "@context" => "https://schema.org", "@type" => "BreadcrumbList", "itemListElement" => items }
end

def jsonld(path)
  physician = {
    "@context" => "https://schema.org", "@type" => ["Physician", "MedicalBusiness"],
    "name" => "Dr. Daniel Cardona",
    "description" => "Cirujano plástico en Bogotá, especialista en cirugía de lipedema y cirugía corporal.",
    "url" => SITE + "/", "image" => SITE + "/assets/img/og-dr-daniel-cardona.jpg",
    "medicalSpecialty" => "PlasticSurgery", "telephone" => "+#{WA}",
    "alumniOf" => [{ "@type" => "CollegeOrUniversity", "name" => "Universidad del Rosario" }, { "@type" => "CollegeOrUniversity", "name" => "Universidad Militar Nueva Granada" }],
    "memberOf" => { "@type" => "Organization", "name" => "Sociedad Colombiana de Cirugía Plástica (SCCP)" },
    "address" => { "@type" => "PostalAddress", "streetAddress" => "Edificio Pluss 127", "addressLocality" => "Bogotá", "addressRegion" => "Bogotá D.C.", "addressCountry" => "CO" },
    "sameAs" => [IG],
  }
  out = [physician]
  out << breadcrumb_ld(path) unless path.empty?
  out.concat(PAGE_LD[path])
  if false
    out << { "@context" => "https://schema.org", "@type" => "FAQPage",
             "mainEntity" => FAQ.map { |q, a| { "@type" => "Question", "name" => q, "acceptedAnswer" => { "@type" => "Answer", "text" => a } } } }
  end
  out.map { |o| %(<script type="application/ld+json">#{JSON.generate(o)}</script>) }.join("\n")
end

def page_head(rel, eyebrow, title, lead, crumbs = nil)
  bc = ""
  if crumbs
    parts = crumbs.map { |href, l| href ? %(<span aria-hidden="true">/</span><a href="#{rel}#{href}">#{l}</a>) : %(<span aria-hidden="true">/</span><span aria-current="page">#{l}</span>) }.join
    bc = %(<nav class="crumbs" aria-label="Ruta"><a href="#{rel}">Inicio</a>#{parts}</nav>)
  end
  <<~HTML
    <section class="phead">
      <div class="wrap">
        #{bc}
        <p class="eyebrow">#{eyebrow}</p>
        <h1>#{title}</h1>
        <p class="lead">#{lead}</p>
      </div>
    </section>
  HTML
end

def layout(path, title, desc, body, extra_head = "", og = "og-dr-daniel-cardona.jpg")
  rel = "../" * path.count("/")
  home = rel.empty? ? "./" : rel
  chev = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" aria-hidden="true"><path d="M6 9l6 6 6-6"/></svg>'
  nav = NAV.map { |href, label|
    cur = path.start_with?(href) ? ' aria-current="page"' : ""
    if href == "cirugia-corporal/"
      items = [["lipedema/", "Cirugía de lipedema", "Protocolo LegSculpt360"]] + SURGERIES.map { |x| ["cirugia-corporal/#{x[:slug]}/", x[:name], x[:menu]] }
      sub = items.map { |u, n, d| %(<a href="#{rel}#{u}"#{path == u ? ' aria-current="page"' : ""}><strong>#{n}</strong><span>#{h(d)}</span></a>) }.join
      %(<div class="nav__group"><a class="nav__top" href="#{rel}#{href}"#{cur}>#{label}</a><button class="nav__toggle" type="button" aria-expanded="false" aria-controls="sub-cirugias" aria-label="Ver las cirugías">#{chev}</button><div class="nav__sub" id="sub-cirugias">#{sub}<a class="nav__all" href="#{rel}#{href}">Ver todas las cirugías</a></div></div>)
    else
      %(<a href="#{rel}#{href}"#{cur}>#{label}</a>)
    end
  }.join
  body = body.call(rel)
  canonical = extra_head.empty? ? %(<link rel="canonical" href="#{SITE}/#{path}">) : extra_head
  <<~HTML
    <!doctype html>
    <html lang="es-CO">
    <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>#{h(title)}</title>
    <meta name="description" content="#{h(desc)}">
    #{canonical}
    <meta name="robots" content="index, follow, max-image-preview:large">
    <meta name="author" content="Dr. Daniel Cardona">
    <meta name="geo.region" content="CO-DC">
    <meta name="geo.placename" content="Bogotá">
    <meta name="theme-color" content="#002E51">
    <meta property="og:type" content="website">
    <meta property="og:locale" content="es_CO">
    <meta property="og:site_name" content="Dr. Daniel Cardona">
    <meta property="og:title" content="#{h(title)}">
    <meta property="og:description" content="#{h(desc)}">
    <meta property="og:url" content="#{SITE}/#{path}">
    <meta property="og:image" content="#{SITE}/assets/img/#{og}">
    <meta property="og:image:alt" content="Dr. Daniel Cardona, cirujano plástico en Bogotá">
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" content="#{h(title)}">
    <meta name="twitter:description" content="#{h(desc)}">
    <link rel="icon" type="image/png" href="#{rel}assets/img/marca/icono.png">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Instrument+Sans:wght@400;500;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="#{rel}assets/css/styles.css?v=#{VERSION}">
    #{jsonld(path)}
    </head>
    <body>
    <a class="skip" href="#contenido">Saltar al contenido</a>
    <header class="top">
      <div class="wrap top__inner">
        <a class="brand" href="#{home}" aria-label="Dr. Daniel Cardona, inicio"><img src="#{rel}assets/img/marca/logo-dr-daniel-cardona.png" alt="Dr. Daniel Cardona, cirujano plástico y reconstructivo" width="1000" height="323"></a>
        <nav class="nav" id="menu" aria-label="Principal">#{nav}</nav>
        #{wa_btn("Agendar", "btn btn--primary btn--sm top__cta")}
        <button class="burger" type="button" aria-expanded="false" aria-controls="menu" aria-label="Abrir menú"><span></span><span></span></button>
      </div>
    </header>
    <main id="contenido">
    #{body}
    </main>
    <footer class="foot">
      <div class="wrap foot__grid">
        <div>
          <img class="foot__logo" src="#{rel}assets/img/marca/sello-dr-daniel-cardona.png" alt="" width="400" height="418" loading="lazy">
          <p>Cirujano plástico y reconstructivo en Bogotá. Cirugía de lipedema con el protocolo LegSculpt360 y cirugía corporal.</p>
        </div>
        <div>
          <p class="eyebrow">Páginas</p>
          <ul class="foot__list">
            <li><a href="#{home}">Inicio</a></li>
            #{NAV.map { |href, label| %(<li><a href="#{rel}#{href}">#{label}</a></li>) }.join}
          </ul>
        </div>
        <div>
          <p class="eyebrow">Cirugías</p>
          <ul class="foot__list">
            <li><a href="#{rel}lipedema/">Cirugía de lipedema</a></li>
            #{SURGERIES.map { |s| %(<li><a href="#{rel}cirugia-corporal/#{s[:slug]}/">#{s[:name]}</a></li>) }.join}
          </ul>
        </div>
        <div>
          <p class="eyebrow">Contacto</p>
          <ul class="foot__list">
            <li><a href="#{h(wa_url)}" target="_blank" rel="noopener" data-wa>WhatsApp #{WA_TXT}</a></li>
            <li><a href="#{IG}" target="_blank" rel="noopener">Instagram @dr.danielcardona</a></li>
            <li><a href="#{MAPS}" target="_blank" rel="noopener">#{ADDRESS}</a></li>
          </ul>
        </div>
      </div>
      <div class="wrap foot__legal">
        <p>© #{Time.now.year} Dr. Daniel Cardona. Los resultados varían según cada paciente. La información de este sitio no reemplaza una valoración médica.</p>
      </div>
    </footer>
    <a class="wa-float" href="#{h(wa_url)}" target="_blank" rel="noopener" data-wa aria-label="Escribir por WhatsApp">#{WA_ICON}</a>
    <a class="wa-bar" href="#{h(wa_url)}" target="_blank" rel="noopener" data-wa>#{WA_ICON}<span>Agendar valoración<small>Respuesta por WhatsApp</small></span></a>
    <script src="#{rel}assets/js/main.js?v=#{VERSION}" defer></script>
    </body>
    </html>
  HTML
end

PAGES = {}
PAGE_LD[""] << faq_ld(FAQ)
PAGE_LD["lipedema/"] << procedure_ld("Cirugía de lipedema (protocolo LegSculpt360)", "Cirugía de descarga para lipedema con drenaje linfático y seguimiento durante un año, en Bogotá.", "lipedema/")
PAGE_LD["lipedema/"] << faq_ld(LIPEDEMA_FAQ + FAQ)

# ---------------------------------------------------------------- inicio
PAGES[""] = {
  title: "Dr. Daniel Cardona | Cirujano plástico y lipedema en Bogotá",
  desc: "Cirujano plástico en Bogotá especialista en cirugía de lipedema (protocolo LegSculpt360) y cirugía corporal. Consulta presencial o virtual.",
  body: lambda { |rel| <<~HTML },
    <section class="hero">
      <div class="hero__media">
        <img src="#{rel}assets/img/dr-cardona-lipedema.jpg" alt="El Dr. Daniel Cardona en el quirófano, junto a la grasa extraída en una cirugía de lipedema" width="640" height="940" fetchpriority="high">
      </div>
      <div class="wrap hero__inner">
        <div class="hero__copy">
          <p class="eyebrow eyebrow--light">Cirujano plástico · Bogotá</p>
          <h1>Cirugía de lipedema para vivir sin dolor en las piernas</h1>
          <p class="hero__lead">El Dr. Daniel Cardona trata el lipedema con el protocolo LegSculpt360: cirugía de descarga, drenaje linfático y un año de seguimiento. También realiza cirugía plástica corporal.</p>
          <div class="hero__actions">
            #{wa_btn("Agendar valoración", "btn btn--light")}
            <a class="btn btn--ghost-light" href="#{rel}lipedema/">Qué es el lipedema #{ARROW}</a>
          </div>
        </div>
        <dl class="hero__facts">
          <div><dt>Consulta</dt><dd>Presencial o virtual · $350.000 COP</dd></div>
          <div><dt>Ubicación</dt><dd>Usaquén, Bogotá</dd></div>
          <div><dt>Pacientes</dt><dd>Nacionales e internacionales</dd></div>
        </dl>
      </div>
    </section>

    <section class="section">
      <div class="wrap split">
        <div class="split__text reveal">
          <p class="eyebrow">El problema real</p>
          <h2>No es falta de disciplina. Puede ser lipedema.</h2>
          <p>Si llevas años con dolor, pesadez e inflamación en las piernas que no mejoran con dieta ni ejercicio, y te han dicho que es obesidad o celulitis, necesitas un diagnóstico claro.</p>
          <p>El lipedema es una condición médica real que requiere un abordaje especializado. No es solo estética: es dolor, limitación y pérdida de calidad de vida.</p>
          <a class="link" href="#{rel}lipedema/">Conoce la cirugía de lipedema #{ARROW}</a>
        </div>
        <ul class="checks reveal">
          <li>Dolor y pesadez constante en piernas o brazos</li>
          <li>Desproporción entre la parte de arriba y la de abajo del cuerpo</li>
          <li>Pérdida de tiempo, dinero y autoestima en tratamientos que no funcionan</li>
          <li>La grasa de las piernas no baja con dieta ni ejercicio</li>
          <li>Te dijeron que era obesidad o celulitis</li>
        </ul>
      </div>
    </section>

    <section class="section section--paper">
      <div class="wrap">
        <div class="sechead reveal">
          <p class="eyebrow">Protocolo LegSculpt360</p>
          <h2>Cirugía de descarga, drenaje linfático y un año de seguimiento</h2>
          <p>No solo operar: entender, educar y acompañar. El plan integra criterios médicos claros, terapia conservadora y controles a largo plazo.</p>
        </div>
        #{steps_html(STEPS)}
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <div class="sechead sechead--row reveal">
          <div>
            <p class="eyebrow">Resultados reales</p>
            <h2>Pacientes del Dr. Cardona</h2>
          </div>
          <a class="link" href="#{rel}resultados/">Ver todos los resultados #{ARROW}</a>
        </div>
        <div class="cases cases--3 cases--home reveal">
          #{CASES[:lipedema].first(3).map { |b, l| card(rel, b, l) }.join}
        </div>
        <p class="note">Fotos de pacientes del Dr. Cardona. Los resultados varían en cada paciente.</p>
      </div>
    </section>

    <section class="section section--navy">
      <div class="wrap">
        <div class="sechead sechead--row reveal">
          <div>
            <p class="eyebrow eyebrow--light">Cirugía plástica corporal</p>
            <h2>Más allá del lipedema</h2>
          </div>
          <a class="link link--light" href="#{rel}cirugia-corporal/">Todas las cirugías #{ARROW}</a>
        </div>
        <ul class="rows rows--light reveal">
          #{surgery_rows(rel)}
        </ul>
      </div>
    </section>

    <section class="section">
      <div class="wrap split split--media">
        <figure class="split__media reveal">
          <img src="#{rel}assets/img/lipedema-world-congress-roma.jpg" alt="El Dr. Daniel Cardona en el Lipedema World Congress 2025 en Roma" width="1600" height="1200" loading="lazy">
          <figcaption>Lipedema World Congress 2025 · Roma</figcaption>
        </figure>
        <div class="split__text reveal">
          <p class="eyebrow">El doctor</p>
          <h2>Dr. Daniel Cardona</h2>
          <p>Cirujano plástico, reconstructivo y estético de la Universidad Militar Nueva Granada y miembro de la Sociedad Colombiana de Cirugía Plástica (SCCP). Dedica su práctica a la cirugía de lipedema y a la cirugía corporal, con un enfoque que pone primero el diagnóstico, la educación del paciente y el seguimiento.</p>
          <blockquote class="quote">“El objetivo no es solo mejorar la apariencia, sino reducir el dolor, mejorar la movilidad y recuperar calidad de vida.”</blockquote>
          <a class="link" href="#{rel}dr-daniel-cardona/">Conoce al doctor #{ARROW}</a>
        </div>
      </div>
    </section>

    <section class="section section--paper">
      <div class="wrap faq">
        <div class="sechead reveal">
          <p class="eyebrow">Preguntas frecuentes</p>
          <h2>Lo que más nos preguntan</h2>
        </div>
        <div class="faq__list reveal">#{faq_html(FAQ)}</div>
      </div>
    </section>

    #{cta_band}
  HTML
}

# ---------------------------------------------------------------- lipedema
PAGES["lipedema/"] = {
  title: "Cirugía de lipedema en Bogotá: LegSculpt360 | Dr. Cardona",
  desc: "Cirugía de lipedema en Bogotá con el protocolo LegSculpt360: cirugía de descarga, drenaje linfático y seguimiento de un año. Consulta presencial o virtual.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Cirugía de lipedema · Bogotá", "Recupera tu confianza con cirugía de lipedema", "Protocolo LegSculpt360: cirugía de descarga, drenaje linfático y seguimiento durante un año, para reducir el dolor, mejorar la movilidad y recuperar tu calidad de vida.", [[nil, "Lipedema"]])}
    <section class="section section--tight">
      <div class="wrap">
        <div class="page-actions">#{wa_btn("Agendar valoración de lipedema", "btn btn--primary", "Hola Dr. Cardona, quiero agendar una valoración de lipedema.")}<p>#{CONSULTA}</p></div>
      </div>
    </section>

    <section class="section">
      <div class="wrap split">
        <div class="split__text reveal">
          <p class="eyebrow">Qué es</p>
          <h2>El lipedema es una condición médica, no un problema de voluntad</h2>
          <p>Es una enfermedad crónica del tejido graso que afecta casi siempre a mujeres. La grasa se acumula de forma simétrica en piernas y, a veces, en brazos, y no responde a la dieta ni al ejercicio como la grasa común.</p>
          <p>Por eso muchas pacientes pasan años con diagnósticos de obesidad o celulitis, gastando tiempo, dinero y autoestima sin encontrar una respuesta.</p>
          #{provisional("PROVISIONAL: descripción médica general, por validar con el doctor")}
        </div>
        <figure class="split__media reveal">
          <img src="#{rel}assets/img/congreso-lipedema-conferencia.jpg" alt="Conferencia sobre lipedema en el Lipedema World Congress" width="1400" height="1050" loading="lazy">
        </figure>
      </div>
    </section>

    <section class="section section--paper">
      <div class="wrap split">
        <div class="split__text reveal">
          <p class="eyebrow">Señales</p>
          <h2>¿Te identificas con esto?</h2>
          <p>Si te pasa, no estás sola. Una valoración especializada define si es lipedema y en qué grado.</p>
        </div>
        <ul class="checks reveal">
          <li>Dolor y pesadez constante en piernas y/o brazos</li>
          <li>Desproporción corporal frustrante</li>
          <li>Me dijeron que es obesidad o celulitis</li>
          <li>Pérdida de tiempo, dinero y autoestima</li>
          <li>Necesito un diagnóstico claro y un tratamiento real</li>
        </ul>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <div class="sechead reveal">
          <p class="eyebrow">Etapas</p>
          <h2>Cómo avanza el lipedema</h2>
          <p>El lipedema se clasifica según cómo se ven y se sienten la piel y el tejido graso. La etapa ayuda a definir el tratamiento.</p>
        </div>
        <ul class="types reveal">
          #{LIPEDEMA_STAGES.map { |t, d| %(<li><h3>#{t}</h3><p>#{d}</p></li>) }.join}
        </ul>
        #{provisional("PROVISIONAL: clasificación general, por validar con el doctor")}
      </div>
    </section>
    <section class="section section--paper">
      <div class="wrap">
        <div class="sechead reveal">
          <p class="eyebrow">La solución integral</p>
          <h2>Protocolo LegSculpt360</h2>
          <p>El lipedema es crónico, por eso el tratamiento no termina en el quirófano.</p>
        </div>
        <ul class="pairs reveal">
          <li><span>No solo cirugía</span><strong>Tratamiento completo</strong></li>
          <li><span>No solo estética</span><strong>Funcionalidad y calidad de vida</strong></li>
          <li><span>No solo operar</span><strong>Entender, educar y acompañar</strong></li>
          <li><span>No solo un día</span><strong>Seguimiento y optimización continua</strong></li>
        </ul>
      </div>
    </section>

    <section class="section section--navy">
      <div class="wrap">
        <div class="sechead reveal">
          <p class="eyebrow eyebrow--light">El proceso</p>
          <h2>Paso a paso</h2>
          <p>Cada caso es único. El protocolo se personaliza según tu diagnóstico y tus objetivos.</p>
        </div>
        #{steps_html(STEPS, "steps steps--light")}
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <div class="sechead sechead--row reveal">
          <div>
            <p class="eyebrow">Resultados reales</p>
            <h2>Antes y después de la cirugía de lipedema</h2>
          </div>
          <a class="link" href="#{rel}resultados/">Más resultados #{ARROW}</a>
        </div>
        <div class="cases cases--3 cases--short reveal">
          #{CASES[:lipedema].map { |b, l| card(rel, b, l) }.join}
        </div>
        <p class="note">Fotos de pacientes del Dr. Cardona. Los resultados varían en cada paciente.</p>
      </div>
    </section>

    <section class="section section--paper">
      <div class="wrap split split--media">
        <figure class="split__media reveal">
          <img src="#{rel}assets/img/lipedema-tejido-extraido.jpg" alt="Tejido graso extraído en una cirugía de lipedema" width="1400" height="1050" loading="lazy">
        </figure>
        <div class="split__text reveal">
          <p class="eyebrow">Pacientes de otras ciudades y países</p>
          <h2>Te acompañamos desde antes de viajar</h2>
          <p>Coordinamos por WhatsApp la valoración (puede ser virtual), el cronograma de estancia recomendado, las indicaciones antes del viaje y el seguimiento remoto después de la cirugía.</p>
          #{wa_btn("Coordinar mi valoración", "btn btn--primary", "Hola Dr. Cardona, soy de otra ciudad o país y quiero una valoración de lipedema.")}
        </div>
      </div>
    </section>

    <section class="section">
      <div class="wrap faq">
        <div class="sechead reveal">
          <p class="eyebrow">Preguntas frecuentes</p>
          <h2>Dudas sobre la cirugía de lipedema</h2>
        </div>
        <div class="faq__list reveal">#{faq_html(LIPEDEMA_FAQ + FAQ)}</div>
      </div>
    </section>

    #{cta_band("¿Lista para dar el primer paso?", "Agenda tu valoración y obtén un diagnóstico claro. Si necesitas reprogramar, te apoyamos con flexibilidad.")}
  HTML
}

# ---------------------------------------------------------------- cirugía corporal
PAGES["cirugia-corporal/"] = {
  title: "Cirugía plástica corporal en Bogotá | Dr. Daniel Cardona",
  desc: "Lipoescultura VASER, mamoplastia, mommy makeover y contorno de brazos con el Dr. Daniel Cardona, cirujano plástico en Bogotá.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Cirugía plástica corporal", "Cirugías para el contorno del cuerpo", "Además de la cirugía de lipedema, el Dr. Cardona realiza procedimientos de cirugía plástica corporal. Todo empieza con una valoración para definir qué necesitas y qué no.", [[nil, "Cirugía corporal"]])}
    <section class="section section--tight">
      <div class="wrap">
        <ul class="rows">
          <li><a href="#{rel}lipedema/"><span class="rows__name">Cirugía de lipedema</span><span class="rows__desc">Protocolo LegSculpt360: cirugía de descarga, drenaje linfático y seguimiento por un año.</span>#{ARROW}</a></li>
          #{surgery_rows(rel)}
        </ul>
        <p class="note">También realiza procedimientos faciales como blefaroplastia e inyectables. Pregunta por ellos en tu valoración.</p>
        <div class="split__text" style="margin-top:48px">
          <h2>Cirugía plástica corporal con un plan para ti</h2>
          <p>Cada cuerpo es distinto. Por eso ninguna cirugía se define por catálogo: el Dr. Cardona revisa tu historia clínica, tu anatomía y lo que buscas, y te explica qué procedimiento tiene sentido, cuál no, y cómo será la recuperación.</p>
          <p>Las cirugías se realizan en Bogotá, con controles programados después del procedimiento. Si vienes de otra ciudad o país, la valoración puede ser virtual y coordinamos tu estancia por WhatsApp.</p>
        </div>
      </div>
    </section>
    <section class="section section--paper">
      <div class="wrap split split--media">
        <figure class="split__media reveal">
          <img src="#{rel}assets/img/dr-cardona-implante.jpg" alt="El Dr. Daniel Cardona en el quirófano" width="1300" height="1625" loading="lazy">
        </figure>
        <div class="split__text reveal">
          <p class="eyebrow">Cómo trabajamos</p>
          <h2>Primero el diagnóstico, después la cirugía</h2>
          <p>En la valoración se revisa tu historia clínica, se examina la zona y se habla con claridad de opciones, riesgos, recuperación y resultados esperados. Si una cirugía no es para ti, te lo diremos.</p>
          #{wa_btn}
        </div>
      </div>
    </section>
    #{cta_band}
  HTML
}

SURGERIES.each do |s|
  c = SERVICE_CONTENT[s[:slug]]
  spath = "cirugia-corporal/#{s[:slug]}/"
  PAGE_LD[spath] << procedure_ld(s[:name], s[:desc], spath)
  PAGE_LD[spath] << faq_ld(c[:faq] + FAQ.values_at(1, 5))
  PAGES[spath] = {
    title: "#{s[:seo] || s[:title]} | Dr. Daniel Cardona",
    desc: s[:desc],
    body: lambda { |rel|
      media = if s[:slug] == "mamoplastia"
                %(<div class="cases cases--2">#{CASES[:mamoplastia].first(2).map { |b, l| card(rel, b, l) }.join}</div>)
              elsif s[:slug] == "mommy-makeover"
                %(<div class="cases cases--2">#{CASES[:mommy].map { |b, l| card(rel, b, l) }.join}</div>)
              elsif s[:slug] == "brazos"
                %(<div class="cases cases--2">#{CASES[:brazos].map { |b, l| card(rel, b, l) }.join}</div>)
              elsif s[:photo]
                %(<figure class="split__media split__media--tall"><img src="#{rel}assets/img/#{s[:photo]}" alt="#{h(s[:photo_alt])}" loading="lazy" width="1400" height="1050"></figure>)
              else
                %(<figure class="split__media split__media--tall"><img src="#{rel}assets/img/dr-cardona-implante.jpg" alt="El Dr. Daniel Cardona en el quirófano" loading="lazy" width="1300" height="1625"></figure>)
              end
      others = [["lipedema/", "Cirugía de lipedema", "Protocolo LegSculpt360: cirugía de descarga, drenaje linfático y seguimiento por un año."]] +
               SURGERIES.reject { |x| x[:slug] == s[:slug] }.map { |x| ["cirugia-corporal/#{x[:slug]}/", x[:name], x[:short]] }
      <<~HTML
        #{page_head(rel, "Cirugía corporal · Bogotá", s[:title], s[:intro], [["cirugia-corporal/", "Cirugía corporal"], [nil, s[:name]]])}
        <section class="section section--tight">
          <div class="wrap">
            <div class="page-actions">#{wa_btn("Agendar valoración", "btn btn--primary", "Hola Dr. Cardona, quiero una valoración para #{s[:name].downcase}.")}<p>#{CONSULTA}</p></div>
            #{provisional}
          </div>
        </section>

        <section class="section">
          <div class="wrap split">
            <div class="split__text reveal">
              <p class="eyebrow">Qué es</p>
              <h2>#{c[:what_title]}</h2>
              #{c[:what].map { |p| "<p>#{p}</p>" }.join}
            </div>
            <div class="reveal">#{media}</div>
          </div>
        </section>

        <section class="section section--paper">
          <div class="wrap">
            <div class="sechead reveal">
              <p class="eyebrow">Opciones</p>
              <h2>#{c[:types_title]}</h2>
            </div>
            <ul class="types reveal">
              #{c[:types].map { |t, d| %(<li><h3>#{t}</h3><p>#{d}</p></li>) }.join}
            </ul>
          </div>
        </section>

        <section class="section">
          <div class="wrap cols2">
            <div class="reveal">
              <p class="eyebrow">¿Para quién es?</p>
              <h2>Puede ser para ti si tienes…</h2>
              <ul class="checks">#{s[:for].map { |x| "<li>#{x}</li>" }.join}</ul>
            </div>
            <div class="reveal">
              <p class="eyebrow">Antes de decidir</p>
              <h2>Cuándo no es el momento</h2>
              <ul class="checks checks--no">#{c[:not_for].map { |x| "<li>#{x}</li>" }.join}</ul>
            </div>
          </div>
        </section>

        <section class="section section--navy">
          <div class="wrap">
            <div class="sechead reveal">
              <p class="eyebrow eyebrow--light">El procedimiento</p>
              <h2>¿Cómo se realiza?</h2>
              <p>Cada cirugía se planea en la valoración. Este es el recorrido general.</p>
            </div>
            #{steps_html(c[:how], "steps steps--light")}
          </div>
        </section>

        <section class="section section--paper">
          <div class="wrap">
            <div class="sechead reveal">
              <p class="eyebrow">Recuperación</p>
              <h2>Qué esperar después de la cirugía</h2>
              <p>Los tiempos varían en cada paciente. En los controles el Dr. Cardona ajusta las indicaciones a tu evolución.</p>
            </div>
            #{steps_html(c[:recovery])}
          </div>
        </section>

        <section class="section">
          <div class="wrap faq">
            <div class="sechead reveal"><p class="eyebrow">Preguntas frecuentes</p><h2>#{c[:faq_title]}</h2></div>
            <div class="faq__list reveal">#{faq_html(c[:faq] + FAQ.values_at(1, 5))}</div>
          </div>
        </section>

        <section class="section section--paper">
          <div class="wrap">
            <div class="sechead reveal"><p class="eyebrow">Otras cirugías</p><h2>También te puede interesar</h2></div>
            <ul class="rows reveal">
              #{others.map { |u, n, d| %(<li><a href="#{rel}#{u}"><span class="rows__name">#{n}</span><span class="rows__desc">#{d}</span>#{ARROW}</a></li>) }.join("\n")}
            </ul>
          </div>
        </section>
        #{cta_band("Agenda tu valoración de #{s[:name].downcase}")}
      HTML
    },
  }
end

# ---------------------------------------------------------------- resultados
PAGES["resultados/"] = {
  title: "Resultados: antes y después | Dr. Daniel Cardona",
  desc: "Antes y después reales de pacientes del Dr. Daniel Cardona: cirugía de lipedema, contorno de brazos y mamoplastia.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Resultados reales", "Antes y después", "Pacientes del Dr. Daniel Cardona. Fotos de pacientes del Dr. Cardona. Los resultados varían en cada paciente.", [[nil, "Resultados"]])}
    <section class="section section--tight">
      <div class="wrap">
        <div class="filters" role="group" aria-label="Filtrar resultados">
          <button type="button" aria-pressed="true" data-filter="all">Todos</button>
          <button type="button" aria-pressed="false" data-filter="lipedema">Lipedema</button>
          <button type="button" aria-pressed="false" data-filter="brazos">Brazos</button>
          <button type="button" aria-pressed="false" data-filter="mamoplastia">Mamoplastia</button>
        </div>
        <div class="cases cases--3" data-grid>
          #{CASES[:lipedema].map { |b, l| %(<div data-cat="lipedema">#{card(rel, b, l)}</div>) }.join}
          #{CASES[:brazos].map { |b, l| %(<div data-cat="brazos">#{card(rel, b, l)}</div>) }.join}
          #{CASES[:mamoplastia].map { |b, l| %(<div data-cat="mamoplastia">#{card(rel, b, l)}</div>) }.join}
        </div>
      </div>
    </section>
    #{cta_band("¿Quieres saber qué resultado es posible en tu caso?")}
  HTML
}

# ---------------------------------------------------------------- el doctor
PAGES["dr-daniel-cardona/"] = {
  title: "Sobre el Dr. Daniel Cardona | Cirujano plástico en Bogotá",
  desc: "Dr. Daniel Cardona, cirujano plástico de la Universidad Militar Nueva Granada y miembro de la SCCP. Cirugía de lipedema y corporal en Bogotá.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "El doctor", "Dr. Daniel Cardona", "Cirujano plástico, reconstructivo y estético en Bogotá, miembro de la SCCP. Cirugía de lipedema, cirugía corporal y facial.", [[nil, "El doctor"]])}
    <section class="section section--tight">
      <div class="wrap split split--media">
        <figure class="split__media split__media--tall reveal">
          <img src="#{rel}assets/img/dr-cardona-retrato.jpg" alt="El Dr. Daniel Cardona con bata de cirujano plástico" width="830" height="1000" loading="lazy">
        </figure>
        <div class="split__text reveal">
          <p class="eyebrow">Su enfoque</p>
          <h2>Entender, educar y acompañar</h2>
          <p>El Dr. Cardona creó el protocolo LegSculpt360 porque el lipedema no se resuelve con “operarse y ya”. Su trabajo combina criterios médicos claros, educación del paciente, coordinación con terapia conservadora y seguimiento a largo plazo.</p>
          <blockquote class="quote">“El objetivo no es solo mejorar la apariencia, sino reducir el dolor, mejorar la movilidad y recuperar calidad de vida.”</blockquote>
          <h3 class="minih">Formación</h3>
          <ul class="kvlist">
            <li><span>Medicina</span>Médico general, Universidad del Rosario</li>
            <li><span>Especialidad</span>Cirugía plástica, reconstructiva y estética, Universidad Militar Nueva Granada</li>
            <li><span>Sociedades</span>Miembro de la Sociedad Colombiana de Cirugía Plástica (SCCP)</li>
            <li><span>Actualización</span>Lipedema World Congress 2025, Roma</li>
          </ul>
        </div>
      </div>
    </section>
    <section class="section section--paper">
      <div class="wrap">
        <div class="sechead reveal">
          <p class="eyebrow">Actualización constante</p>
          <h2>Lipedema World Congress 2025 · Roma</h2>
          <p>El Dr. Cardona participa en los encuentros internacionales donde se discute el diagnóstico y el tratamiento del lipedema.</p>
        </div>
        <div class="gallery reveal">
          <img src="#{rel}assets/img/lipedema-world-congress-roma.jpg" alt="El Dr. Cardona en la entrada del Lipedema World Congress 2025 en Roma" width="1600" height="1200" loading="lazy">
          <img src="#{rel}assets/img/congreso-lipedema-conferencia.jpg" alt="Conferencia en el Lipedema World Congress" width="1400" height="1050" loading="lazy">
          <img src="#{rel}assets/img/congreso-lipedema-colegas.jpg" alt="El Dr. Cardona con colegas en el congreso de lipedema" width="1400" height="1050" loading="lazy">
        </div>
      </div>
    </section>
    <section class="section">
      <div class="wrap split split--media">
        <div class="split__text reveal">
          <p class="eyebrow">En quirófano</p>
          <h2>Cada cirugía empieza en la valoración</h2>
          <p>Cada procedimiento se planea desde la valoración y continúa con controles y terapias de apoyo, para que el resultado se mantenga en el tiempo.</p>
          <a class="link" href="#{rel}lipedema/">Ver el protocolo LegSculpt360 #{ARROW}</a>
        </div>
        <figure class="split__media split__media--tall reveal">
          <img src="#{rel}assets/img/dr-cardona-quirofano-implante.jpg" alt="El Dr. Daniel Cardona en el quirófano" width="1300" height="1625" loading="lazy">
        </figure>
      </div>
    </section>
    #{cta_band}
  HTML
}

# ---------------------------------------------------------------- contacto
PAGES["contacto/"] = {
  title: "Contacto y citas | Dr. Daniel Cardona · Bogotá",
  desc: "Agenda tu valoración con el Dr. Daniel Cardona por WhatsApp. Consulta presencial en Usaquén, Bogotá, o virtual. $350.000 COP; pacientes del exterior, 100 USD.",
  body: lambda { |rel| <<~HTML },
    #{page_head(rel, "Contacto", "Agenda tu valoración", "Escríbenos por WhatsApp con tu nombre, ciudad o país y el motivo de consulta. El equipo te responde para coordinar la fecha.", [[nil, "Contacto"]])}
    <section class="section section--tight">
      <div class="wrap contact">
        <div class="contact__main">
          #{wa_btn("Escribir por WhatsApp", "btn btn--primary btn--lg")}
          <dl class="kvlist kvlist--big">
            <div><dt>WhatsApp</dt><dd><a href="#{h(wa_url)}" target="_blank" rel="noopener" data-wa>#{WA_TXT}</a></dd></div>
            <div><dt>Consulta</dt><dd>Presencial o virtual · $350.000 COP<br>Pacientes del exterior · 100 USD</dd></div>
            <div><dt>Dirección</dt><dd><a href="#{MAPS}" target="_blank" rel="noopener">#{ADDRESS}</a></dd></div>
            <div><dt>Horario</dt><dd><em class="prov">PROVISIONAL: por confirmar</em></dd></div>
            <div><dt>Instagram</dt><dd><a href="#{IG}" target="_blank" rel="noopener">@dr.danielcardona</a></dd></div>
          </dl>
          <p class="note">Si coordinas una cita y necesitas reprogramar, te apoyamos con flexibilidad.</p>
        </div>
        <div class="contact__map">
          <iframe title="Mapa: Edificio Pluss 127, Bogotá" src="https://www.google.com/maps?q=Edificio+Pluss+127+Bogota&amp;output=embed" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
        </div>
      </div>
    </section>
  HTML
}

# ---------------------------------------------------------------- escribir
FileUtils.mkdir_p(OUT)
PAGES.each do |path, pg|
  dir = File.join(OUT, path)
  FileUtils.mkdir_p(dir)
  File.write(File.join(dir, "index.html"), layout(path, pg[:title], pg[:desc], pg[:body]))
end

# 404: GitHub Pages la sirve en cualquier ruta, por eso usa <base> con la ruta del sitio
page404 = lambda { |rel| <<~HTML }
  <section class="phead"><div class="wrap">
    <p class="eyebrow">Error 404</p>
    <h1>Esta página no existe</h1>
    <p class="lead">Puede que el enlace haya cambiado. Vuelve al inicio o escríbenos y te ayudamos.</p>
    <div class="page-actions"><a class="btn btn--primary" href="./">Ir al inicio</a>#{wa_btn("WhatsApp", "btn btn--ghost")}</div>
  </div></section>
HTML
File.write(File.join(OUT, "404.html"), layout("", "Página no encontrada | Dr. Daniel Cardona", "Esta página no existe.", page404, %(<meta name="robots" content="noindex">\n<base href="#{BASE}">)))

File.write(File.join(OUT, "robots.txt"), "User-agent: *\nAllow: /\nSitemap: #{SITE}/sitemap.xml\n")
urls = PAGES.keys.map { |p| "  <url><loc>#{SITE}/#{p}</loc><lastmod>#{Time.now.strftime('%Y-%m-%d')}</lastmod></url>" }.join("\n")
File.write(File.join(OUT, "sitemap.xml"), %(<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n#{urls}\n</urlset>\n))
File.write(File.join(OUT, ".nojekyll"), "")
puts "Listo: #{PAGES.size} páginas en #{OUT}"
