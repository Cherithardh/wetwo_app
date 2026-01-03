import re
import base64

file_path = 'assets/icons/other/budget_streak_fire.svg'
output_path = 'assets/icons/other/budget_streak_fire_colored.png'

with open(file_path, 'r') as f:
    content = f.read()

# Extract image1 (the larger one, likely color)
match = re.search(r'<image id="image1[^"]+"[^>]*xlink:href="data:image/png;base64,([^"]+)"', content, re.DOTALL)

if match:
    data = match.group(1)
    # Remove newlines/whitespace if any
    data = data.replace('\n', '').replace('\r', '')
    
    with open(output_path, 'wb') as out_f:
        out_f.write(base64.b64decode(data))
    print(f"Saved {output_path}")
else:
    print("Could not find image1")
