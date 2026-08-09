from PIL import Image, ImageDraw, ImageFont

def generate_text_image(output_path, text, font_path, font_size, image_size=(600, 200), text_color=(0, 0, 0), bg_color=(255, 255, 255, 0)):
    """
    Generates a PNG image with the specified text and font.

    :param output_path: Path to save the generated image (e.g., 'output.png')
    :param text: The text to display in the image
    :param font_path: Path to the .ttf font file
    :param font_size: Font size for the text
    :param image_size: Tuple indicating the size of the image (width, height)
    :param text_color: Tuple for the text color (R, G, B)
    :param bg_color: Tuple for the background color (R, G, B)
    """
    # Create an image with the specified background color
    image = Image.new("RGBA", image_size, bg_color)
    draw = ImageDraw.Draw(image)

    # Load the font
    try:
        font = ImageFont.truetype(font_path, font_size)
    except OSError:
        raise ValueError(f"Could not load font from {font_path}")

    # Calculate text position to center it
    bbox = draw.textbbox((0, 0), text, font=font)
    text_width = bbox[2] - bbox[0]
    text_height = bbox[3] - bbox[1] 
    x = (image_size[0] - text_width) // 2
    y = (image_size[1] - text_height) // 2

    # Draw the text
    draw.text((x, y), text, font=font, fill=text_color)

    # Save the image
    image.save(output_path, "PNG")