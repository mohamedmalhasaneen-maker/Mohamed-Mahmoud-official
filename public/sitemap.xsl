<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
  version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:sitemap="http://www.sitemaps.org/schemas/sitemap/0.9"
  xmlns:image="http://www.google.com/schemas/sitemap-image/1.1"
>
  <xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes" />
  <xsl:template match="/">
    <html lang="en">
      <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>XML Sitemap — Mohamed Mahmoud Studio</title>
        <style>
          body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            background: #060b18;
            color: #e2e8f0;
            margin: 0;
            padding: 32px 16px;
            line-height: 1.6;
          }
          .container {
            max-width: 960px;
            margin: 0 auto;
            background: #0d162e;
            border: 1px solid rgba(56, 189, 248, 0.22);
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.45);
          }
          h1 {
            margin: 0 0 8px;
            font-size: 22px;
            color: #f8fafc;
          }
          p {
            margin: 0 0 20px;
            color: #94a3b8;
            font-size: 14px;
          }
          table {
            width: 100%;
            border-collapse: collapse;
            font-size: 13px;
          }
          th, td {
            text-align: left;
            padding: 12px 10px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.08);
            vertical-align: top;
          }
          th {
            color: #38bdf8;
            font-weight: 700;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.04em;
          }
          a {
            color: #7dd3fc;
            text-decoration: none;
            word-break: break-all;
          }
          a:hover {
            text-decoration: underline;
          }
          ul {
            margin: 0;
            padding-left: 18px;
          }
          li {
            margin: 4px 0;
          }
        </style>
      </head>
      <body>
        <div class="container">
          <h1>XML Sitemap — Mohamed Mahmoud Studio</h1>
          <p>
            Standard XML Sitemap for Google Search Console &amp; search engine crawlers.
            URLs: <xsl:value-of select="count(sitemap:urlset/sitemap:url)" />
          </p>
          <table>
            <thead>
              <tr>
                <th>URL</th>
                <th>Images</th>
                <th>Priority</th>
                <th>Change Freq</th>
                <th>Last Modified</th>
              </tr>
            </thead>
            <tbody>
              <xsl:for-each select="sitemap:urlset/sitemap:url">
                <tr>
                  <td>
                    <a href="{sitemap:loc}">
                      <xsl:value-of select="sitemap:loc" />
                    </a>
                  </td>
                  <td>
                    <xsl:value-of select="count(image:image)" />
                    <xsl:if test="count(image:image) &gt; 0">
                      <ul>
                        <xsl:for-each select="image:image">
                          <li>
                            <a href="{image:loc}">
                              <xsl:value-of select="image:loc" />
                            </a>
                          </li>
                        </xsl:for-each>
                      </ul>
                    </xsl:if>
                  </td>
                  <td><xsl:value-of select="sitemap:priority" /></td>
                  <td><xsl:value-of select="sitemap:changefreq" /></td>
                  <td><xsl:value-of select="sitemap:lastmod" /></td>
                </tr>
              </xsl:for-each>
            </tbody>
          </table>
        </div>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
