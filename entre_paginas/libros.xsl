<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
 xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html lang="es">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <title>Entre páginas | Mi biblioteca</title>
        <style>
          * { box-sizing: border-box; }
          body { margin:0; background:#f4efe6; color:#332b25; font-family:Georgia,serif; }
          header { padding:58px 8% 48px; background:#47382f; color:#fff8ed; }
          .eyebrow { text-transform:uppercase; letter-spacing:3px; color:#d9bd94; font:12px Arial,sans-serif; }
          h1 { font-size:clamp(38px,6vw,66px); margin:14px 0 8px; font-weight:normal; }
          header p { color:#e8dccc; font:16px/1.6 Arial,sans-serif; max-width:620px; }
          nav { display:flex; gap:12px; flex-wrap:wrap; margin-top:26px; }
          nav a { color:#fff8ed; text-decoration:none; border:1px solid #bba58c; padding:10px 16px; border-radius:30px; font:13px Arial,sans-serif; }
          main { max-width:1120px; margin:0 auto; padding:36px 24px 70px; }
          .intro { margin-bottom:34px; }
          h2 { font-size:29px; font-weight:normal; margin:0 0 8px; }
          .intro p, .note { color:#76685c; font:14px/1.6 Arial,sans-serif; }
          .shelf { margin:36px 0; }
          .shelf-title { display:flex; align-items:center; gap:12px; margin-bottom:18px; }
          .shelf-title span { color:#987653; font:12px Arial,sans-serif; }
          .grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(230px,1fr)); gap:18px; }
          article { background:#fffdf9; border:1px solid #e6ddd1; border-radius:12px; padding:20px; box-shadow:0 5px 18px #3a2b1b0b; }
          .tag { display:inline-block; padding:5px 9px; border-radius:20px; background:#eee5d8; color:#70583f; font:11px Arial,sans-serif; text-transform:uppercase; letter-spacing:.7px; }
          .pending { background:#f3e8d4; color:#89602c; }
          .read { background:#e2eee4; color:#45674b; }
          h3 { font-size:21px; line-height:1.25; margin:15px 0 6px; }
          .author { color:#8a7767; font:13px Arial,sans-serif; margin:0 0 14px; }
          .description { font:14px/1.55 Arial,sans-serif; color:#5f554d; min-height:64px; }
          .details { border-top:1px solid #eee6dc; margin-top:16px; padding-top:12px; color:#87786b; font:12px/1.8 Arial,sans-serif; }
          .empty { color:#8a7767; font:14px Arial,sans-serif; padding:18px; border:1px dashed #cdbda9; border-radius:10px; }
          footer { background:#e9dfd2; text-align:center; padding:24px; color:#76685c; font:12px Arial,sans-serif; }
          @media(max-width:600px) { header {padding:40px 24px;} main {padding:28px 16px;} }
        </style>
      </head>
      <body>
        <header>
          <div class="eyebrow">Un diario entre historias</div>
          <h1>Entre páginas</h1>
          <p>Mi pequeño rincón literario: aventuras por descubrir, historias que recordar y mundos a los que siempre puedo volver.</p>
          <nav>
            <a href="#leidos">Libros leídos</a>
            <a href="#pendientes">Por leer</a>
            <a href="#biblioteca">Toda la biblioteca</a>
          </nav>
        </header>
        <main>
          <section class="intro" id="biblioteca">
            <h2>Mi biblioteca</h2>
            <p>Un registro personal de mis lecturas. El estado y la valoración se pueden modificar directamente en catalogo.xml.</p>
          </section>
          <section class="shelf" id="leidos">
            <div class="shelf-title"><h2>Libros leídos</h2><span>— HISTORIAS TERMINADAS</span></div>
            <div class="grid">
              <xsl:choose>
                <xsl:when test="catalogo/libro[estado='leido']">
                  <xsl:apply-templates select="catalogo/libro[estado='leido']"/>
                </xsl:when>
                <xsl:otherwise><div class="empty">Todavía no has marcado ningún libro como leído. ¡Añade tu primera lectura!</div></xsl:otherwise>
              </xsl:choose>
            </div>
          </section>
          <section class="shelf" id="pendientes">
            <div class="shelf-title"><h2>Mi lista de pendientes</h2><span>— PRÓXIMAS AVENTURAS</span></div>
            <div class="grid">
              <xsl:apply-templates select="catalogo/libro[estado='pendiente']"/>
            </div>
          </section>
          <p class="note">Proyecto realizado con XML, XSLT y HTML.</p>
        </main>
        <footer>ENTRE PÁGINAS · Cada libro, un universo.</footer>
      </body>
    </html>
  </xsl:template>

  <xsl:template match="libro">
    <article>
      <span>
        <xsl:attribute name="class">
          <xsl:text>tag </xsl:text>
          <xsl:choose><xsl:when test="estado='leido'">read</xsl:when><xsl:otherwise>pending</xsl:otherwise></xsl:choose>
        </xsl:attribute>
        <xsl:choose><xsl:when test="estado='leido'">Leído</xsl:when><xsl:otherwise>Por leer</xsl:otherwise></xsl:choose>
      </span>
      <h3><xsl:value-of select="titulo"/></h3>
      <p class="author">por <xsl:value-of select="autor"/></p>
      <p class="description"><xsl:value-of select="descripcion"/></p>
      <div class="details">
        <div><strong>Género:</strong> <xsl:value-of select="genero"/></div>
        <div><strong>Publicación:</strong> <xsl:value-of select="anio"/></div>
        <div><strong>Valoración:</strong> <xsl:choose><xsl:when test="number(valoracion) &gt; 0"><xsl:value-of select="valoracion"/> / 5</xsl:when><xsl:otherwise>Sin valorar</xsl:otherwise></xsl:choose></div>
      </div>
    </article>
  </xsl:template>
</xsl:stylesheet>
