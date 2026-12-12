<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:w="http://schemas.microsoft.com/office/word/2003/wordml">

    <xsl:output method="xml" encoding="UTF-8"/>

    <xsl:template match="/">
        <w:wordDocument>
            <w:body>
                <xsl:for-each select="publikationen/artikel">
                    <w:p>
                        <w:r>
                            <w:rPr>
                                <w:b/>
                            </w:rPr>
                            <w:t>
                                <xsl:value-of select="titel"/>
                            </w:t>
                        </w:r>
                    </w:p>
                    <w:p>
                        <w:r>
                            <w:rPr>
                                <w:i/>
                            </w:rPr>
                            <w:t>
                                <xsl:value-of select="journal"/>
                            </w:t>
                        </w:r>
                    </w:p>
                </xsl:for-each>
            </w:body>
        </w:wordDocument>
    </xsl:template>

</xsl:stylesheet>