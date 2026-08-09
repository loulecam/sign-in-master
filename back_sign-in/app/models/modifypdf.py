from PyPDF2 import PdfReader, PdfWriter
from reportlab.pdfgen import canvas
from reportlab.lib.pagesizes import letter
from io import BytesIO

# Function to add a signature to a specific position on a page
def add_signature_to_pdf(input_pdf, output_pdf, signature_image, page_number=0, x=100, y=100):
    """
    Adds a signature image to a specified page of a PDF file.

    :param input_pdf: Path to the input PDF file
    :param output_pdf: Path to save the output PDF file
    :param signature_image: Path to the signature image file (e.g., PNG)
    :param page_number: Page number to add the signature (0-indexed)
    :param x: X-coordinate for the signature
    :param y: Y-coordinate for the signature
    """
    # Read the input PDF
    reader = PdfReader(input_pdf)
    writer = PdfWriter()

    # Create a PDF overlay with the signature image
    packet = BytesIO()
    can = canvas.Canvas(packet, pagesize=letter)
    can.drawImage(signature_image, x, y, width=225, height=75, mask='auto')
    can.save()
    packet.seek(0)

    # Merge the overlay with the specified page
    overlay_pdf = PdfReader(packet)
    for i, page in enumerate(reader.pages):
        if i == page_number:
            page.merge_page(overlay_pdf.pages[0])
        writer.add_page(page)

    # Write the modified PDF to the output file
    with open(output_pdf, "wb") as output:
        writer.write(output)
