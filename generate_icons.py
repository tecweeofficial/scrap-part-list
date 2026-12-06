import os
from PIL import Image, ImageDraw, ImageFont

def draw_app_icon(size):
    # Create image with deep industrial blue background
    img = Image.new('RGBA', (size, size), (30, 58, 138, 255))
    draw = ImageDraw.Draw(img)

    # Draw gold circular accent in center
    margin = size * 0.12
    circle_bbox = [margin, margin, size - margin, size - margin]
    draw.ellipse(circle_bbox, fill=(245, 158, 11, 255))

    # Inner dark blue circle
    inner_margin = size * 0.17
    inner_bbox = [inner_margin, inner_margin, size - inner_margin, size - inner_margin]
    draw.ellipse(inner_bbox, fill=(15, 23, 42, 255))

    # Draw white Recycling Arrow Triangle / Symbol
    center = size / 2
    r = size * 0.22

    # Draw Rupee symbol ₹ in center if font available, or draw styled ₹
    try:
        font_size = int(size * 0.3)
        font = ImageFont.truetype("arial.ttf", font_size)
        text = "₹"
        bbox = font.getbbox(text)
        w = bbox[2] - bbox[0]
        h = bbox[3] - bbox[1]
        draw.text((center - w/2, center - h/2 - size*0.05), text, fill=(255, 255, 255, 255), font=font)
    except Exception:
        # Fallback: draw rupee bars
        bar_w = size * 0.25
        bar_h = size * 0.04
        draw.rectangle([center - bar_w/2, center - size*0.12, center + bar_w/2, center - size*0.12 + bar_h], fill=(255, 255, 255, 255))
        draw.rectangle([center - bar_w/2, center - size*0.04, center + bar_w/2, center - size*0.04 + bar_h], fill=(255, 255, 255, 255))

    return img

def main():
    base_dir = r"C:\Users\apal7\Music\scap part list\android\app\src\main\res"
    densities = {
        "mipmap-mdpi": 48,
        "mipmap-hdpi": 72,
        "mipmap-xhdpi": 96,
        "mipmap-xxhdpi": 144,
        "mipmap-xxxhdpi": 192,
    }

    base_icon = draw_app_icon(512)
    # Save 512x512 store icon
    store_path = r"C:\Users\apal7\Music\scap part list\android\app\src\main\res\app_icon_512.png"
    base_icon.save(store_path)
    print(f"Saved 512x512 icon to {store_path}")

    for folder, dim in densities.items():
        folder_path = os.path.join(base_dir, folder)
        os.makedirs(folder_path, exist_ok=True)
        resized = base_icon.resize((dim, dim), Image.Resampling.LANCZOS)
        out_path = os.path.join(folder_path, "ic_launcher.png")
        resized.save(out_path)
        print(f"Saved {dim}x{dim} icon to {out_path}")

if __name__ == "__main__":
    main()
