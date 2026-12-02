from pathlib import Path
import re
p = Path('android/app/src/main/AndroidManifest.xml')
s = p.read_text(encoding='utf-8')
s = re.sub(r'android:label="[^"]*"', 'android:label="أذكار"', s, count=1)
if 'android:allowBackup=' not in s:
    s = s.replace('<application', '<application android:allowBackup="false"', 1)
p.write_text(s, encoding='utf-8')
