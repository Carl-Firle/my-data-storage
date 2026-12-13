<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <xsl:output method="html" encoding="UTF-8"/>

    <xsl:template match="/">
        <html>
            <body>
			<p>
    Wurzelelement:
    <xsl:value-of select="name(/*)"/>
</p>

<p>
    Anzahl Gruppen:
    <xsl:value-of select="count(//gruppe)"/>
</p>

<p>
    XML-Inhalt:
    <xsl:value-of select="/"/>
</p>
                <table style="border-collapse:collapse;
                              font-family:Arial;
                              font-size:10pt;"
                       border="1" cellpadding="5">
                    <tr style="background-color:#EEEEEE;">
                        <th>Instrument</th>
                        <th>n</th>
                        <th>Mean</th>
                        <th>SD</th>
                        <th>Median</th>
                    </tr>

<xsl:for-each select="//*[local-name()='gruppe']">
    <tr>
        <td><xsl:value-of select="@name"/></td>
        <td><xsl:value-of select="*[local-name()='n']"/></td>
        <td><xsl:value-of select="*[local-name()='mean']"/></td>
        <td><xsl:value-of select="*[local-name()='sd']"/></td>
        <td><xsl:value-of select="*[local-name()='median']"/></td>
    </tr>
</xsl:for-each>

                </table>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>