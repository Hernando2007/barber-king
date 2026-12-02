# Pone el encabezado de Barber King en todas las páginas de un PDF.
#
# El manual de usuario y los otros manuales ya traen el encabezado en el HTML,
# porque están armados página por página. El SRS es un documento de flujo
# continuo, así que su encabezado se estampa aquí, sobre el PDF ya generado.
#
#   python documentacion/sellar-encabezado.py <pdf> ["Etiqueta del documento"]
#
# Requiere PyMuPDF: pip install pymupdf
import os
import sys

import pymupdf

RAIZ = os.path.dirname(os.path.abspath(__file__))
LOGO = os.path.join(RAIZ, "..", "design", "figma", "marca", "emblema-dorado.png")

NEGRO = (13 / 255, 21 / 255, 41 / 255)
GRIS = (122 / 255, 134 / 255, 152 / 255)
ORO = (231 / 255, 220 / 255, 190 / 255)

PT_POR_MM = 72 / 25.4


def ancho_espaciado(texto, fuente, tamano, espacio):
    ancho = sum(pymupdf.get_text_length(ch, fontname=fuente, fontsize=tamano) for ch in texto)
    return ancho + espacio * max(0, len(texto) - 1)


def escribir_espaciado(page, x, y, texto, fuente, tamano, espacio, color):
    for i, ch in enumerate(texto):
        page.insert_text((x, y), ch, fontname=fuente, fontsize=tamano, color=color)
        x += pymupdf.get_text_length(ch, fontname=fuente, fontsize=tamano) + espacio


def sellar(ruta, etiqueta):
    doc = pymupdf.open(ruta)
    izquierda = 15 * PT_POR_MM
    xref = 0

    for page in doc:
        derecha = page.rect.width - izquierda
        lado = 5.6 * PT_POR_MM
        alto_logo = 8.5

        if xref:
            xref = page.insert_image(
                pymupdf.Rect(izquierda, alto_logo, izquierda + lado, alto_logo + lado),
                xref=xref,
                keep_proportion=True,
            )
        else:
            xref = page.insert_image(
                pymupdf.Rect(izquierda, alto_logo, izquierda + lado, alto_logo + lado),
                filename=LOGO,
                keep_proportion=True,
            )

        x_texto = izquierda + lado + 6.8
        escribir_espaciado(page, x_texto, 20, "BARBER KING", "hebo", 7.8, 1.7, NEGRO)

        texto = etiqueta.upper()
        ancho = ancho_espaciado(texto, "helv", 7, 0.5)
        escribir_espaciado(page, derecha - ancho, 20, texto, "helv", 7, 0.5, GRIS)

        page.draw_line((izquierda, 31.2), (derecha, 31.2), color=ORO, width=1)

    doc.save(ruta, incremental=True, encryption=pymupdf.PDF_ENCRYPT_KEEP)
    doc.close()
    print(f"OK encabezado estampado en {os.path.basename(ruta)}")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Uso: python documentacion/sellar-encabezado.py <pdf> [etiqueta]")
        sys.exit(1)
    sellar(sys.argv[1], sys.argv[2] if len(sys.argv) > 2 else "Barber King")
