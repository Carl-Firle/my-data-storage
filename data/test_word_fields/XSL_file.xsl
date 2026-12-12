<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8"/>

    <xsl:template match="/">
        <html>
            <body>
                <h1>Publikationsliste</h1>

                <xsl:for-each select="publikationen/artikel">
                    <xsl:sort select="jahr" order="descending"/>

                    <p>
                        <b><xsl:value-of select="titel"/></b>
                        <br/>
                        <i><xsl:value-of select="journal"/></i>
                        (<xsl:value-of select="jahr"/>)
                    </p>

                </xsl:for-each>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>