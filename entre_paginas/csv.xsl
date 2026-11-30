<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="text" encoding="UTF-8"/>
  <xsl:template match="/">
    <xsl:text>Titulo;Autor;Anio;Genero;Estado;Valoracion&#10;</xsl:text>
    <xsl:for-each select="catalogo/libro">
      <xsl:value-of select="titulo"/><xsl:text>;</xsl:text>
      <xsl:value-of select="autor"/><xsl:text>;</xsl:text>
      <xsl:value-of select="anio"/><xsl:text>;</xsl:text>
      <xsl:value-of select="genero"/><xsl:text>;</xsl:text>
      <xsl:value-of select="estado"/><xsl:text>;</xsl:text>
      <xsl:value-of select="valoracion"/><xsl:text>&#10;</xsl:text>
    </xsl:for-each>
  </xsl:template>
</xsl:stylesheet>
