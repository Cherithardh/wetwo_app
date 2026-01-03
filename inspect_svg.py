import re

file_path = 'assets/icons/other/budget_streak_fire.svg'

with open(file_path, 'r') as f:
    content = f.read()

# Find all image tags
images = re.findall(r'<image id="([^"]+)"(.*?)xlink:href="data:image/png;base64,([^"]+)"', content, re.DOTALL)

print(f"Found {len(images)} images.")
for img_id, attrs, data in images:
    print(f"ID: {img_id}, Data Length: {len(data)}")
    print(f"Attributes: {attrs}")
