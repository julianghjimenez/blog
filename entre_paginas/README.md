# Entre páginas — Blog de libros

Proyecto de práctica con XML, HTML y XSLT, basado en el ejemplo de catálogo proporcionado.

## Archivos
- `index.html`: página de entrada del blog.
- `catalogo.xml`: datos de los libros. Incluye la instrucción para aplicar la hoja XSL.
- `libros.xsl`: transforma el XML en el blog HTML.
- `csv.xsl`: transformación opcional del catálogo a CSV.

## Personalizar el blog
Abre `catalogo.xml` y modifica los datos de cada elemento `<libro>`.

Para marcar un libro como leído, cambia:
`<estado>pendiente</estado>`
por:
`<estado>leido</estado>`

La valoración se indica de 0 a 5. Usa 0 si todavía no lo has valorado:
`<valoracion>5</valoracion>`

Puedes añadir libros copiando un bloque `<libro>` completo y cambiando su `id`, título, autor y demás datos. Si añades una portada, utiliza una URL directa de una imagen en el elemento `<portada>`.

## Publicar en GitHub Pages
1. Crea un repositorio en GitHub.
2. Sube estos archivos a la raíz del repositorio.
3. Entra en **Settings → Pages**.
4. En **Build and deployment**, elige **Deploy from a branch**.
5. Selecciona la rama `main` y la carpeta `/ (root)`, y guarda.
6. Abre la dirección que GitHub Pages te proporcione.

La transformación XSLT se ejecuta en el navegador al abrir `catalogo.xml`. Si el navegador no aplica la hoja de estilo, abre directamente `catalogo.xml` o prueba otro navegador compatible.

## Comprobación local
Si tienes `xmllint` y `xsltproc` instalados:

```bash
xmllint --noout catalogo.xml
xmllint --noout libros.xsl
xsltproc -o salida.html libros.xsl catalogo.xml
xsltproc -o salida.csv csv.xsl catalogo.xml
```

## Nota sobre los datos
`Roma soy yo` figura atribuido a Santiago Posteguillo (2022). `El universo en tu bolsillo` figura atribuido a Marcus Chown; comprueba que sea la obra/edición que querías incluir.
