import base64
import re
import os

# Paths
fire_svg_path = 'assets/icons/other/budget_streak_fire.svg'
piggy_svg_path = 'assets/icons/other/saving_streak_piggy.svg'
fire_png_out = 'assets/icons/other/budget_streak_fire.png'

# 1. Fix Fire SVG: It contains a base64 PNG. Let's extract it.
#    Since it's just an embedded image, using the PNG direct is better for Flutter than a wrapper SVG.
try:
    with open(fire_svg_path, 'r') as f:
        content = f.read()
        # Find base64 data
        match = re.search(r'xlink:href="data:image/png;base64,([^"]+)"', content)
        if match:
            b64_data = match.group(1)
            img_data = base64.b64decode(b64_data)
            with open(fire_png_out, 'wb') as out_f:
                out_f.write(img_data)
            print(f"Successfully extracted PNG from {fire_svg_path} to {fire_png_out}")
        else:
            print(f"No embedded PNG found in {fire_svg_path}")
except Exception as e:
    print(f"Error processing fire SVG: {e}")

# 2. Fix Piggy SVG: It has a mask that might be causing issues.
#    The mask matches the viewbox, so it's likely unnecessary for basic rendering.
#    We'll just remove the mask reference and the mask definition.
try:
    with open(piggy_svg_path, 'r') as f:
        content = f.read()
    
    # Remove mask attribute from group
    # <g mask="url(#mask0_4689_173)"> -> <g>
    new_content = re.sub(r'<g mask="url\(#[^)]+\)">', '<g>', content)
    
    # Remove mask definition block (optional, but cleaner)
    # <mask ...> ... </mask>
    # Simple regex for the specific mask structure seen in file view
    new_content = re.sub(r'<mask.*?</mask>', '', new_content, flags=re.DOTALL)
    
    with open(piggy_svg_path, 'w') as f:
        f.write(new_content)
    print(f"Successfully simplified {piggy_svg_path}")

except Exception as e:
    print(f"Error processing piggy SVG: {e}")
