"""Write the footer's publication note, with the time to the hour.

Quarto runs this before every render (see pre-render in _quarto.yml).
It writes _variables.yml, which the footer reads with
{{< var published >}}. Only rsync_upload sets SITE_PUBLISH=1, so the
live site shows when it was last deployed and a local render says it
is a local preview instead.
"""

import os
from datetime import datetime
from pathlib import Path

if os.environ.get("SITE_PUBLISH") == "1":
    now = datetime.now().astimezone()
    note = f"Last published {now:%Y-%m-%d %H}:00 {now:%Z}"
else:
    note = "Local preview, not published"
Path("_variables.yml").write_text(f'published: "{note}"\n')
