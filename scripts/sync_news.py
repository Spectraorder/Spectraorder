"""Copy the latest news items from yimingchen.net's _news folder into README.md."""
import base64, json, os, re, urllib.request
from datetime import date

REPO = "Spectraorder/spectraorder.github.io"
LIMIT = 5
START, END = "<!-- NEWS:START -->", "<!-- NEWS:END -->"


def get(url):
    req = urllib.request.Request(url, headers={"Accept": "application/vnd.github+json"})
    token = os.environ.get("GITHUB_TOKEN")
    if token:
        req.add_header("Authorization", f"Bearer {token}")
    with urllib.request.urlopen(req) as r:
        return json.load(r)


items = []
for f in get(f"https://api.github.com/repos/{REPO}/contents/_news"):
    if not f["name"].endswith(".md"):
        continue
    text = base64.b64decode(get(f["url"])["content"]).decode("utf-8")
    m = re.match(r"^---\s*\n(.*?)\n---\s*\n(.*)$", text, re.S)
    if not m:
        continue
    front, body = m.groups()
    d = re.search(r"^date:\s*(\d{4}-\d{2}-\d{2})", front, re.M)
    if not d:
        continue
    body = " ".join(body.split())
    if not body:  # non-inline post: link to its title instead
        t = re.search(r"^title:\s*(.+)$", front, re.M)
        body = t.group(1).strip().strip("\"'") if t else ""
    items.append((date.fromisoformat(d.group(1)), body))

items.sort(reverse=True)
rows = "\n".join(f"| {d.strftime('%b %Y')} | {b} |" for d, b in items[:LIMIT])
block = (
    f"{START}\n| | |\n|:--|:--|\n{rows}\n\n"
    f"<sub>More on <a href=\"https://yimingchen.net/\">yimingchen.net</a></sub>\n{END}"
)

readme = open("README.md", encoding="utf-8").read()
new = re.sub(re.escape(START) + r".*?" + re.escape(END), lambda _: block, readme, flags=re.S)
if new != readme:
    open("README.md", "w", encoding="utf-8", newline="\n").write(new)
    print("README updated")
else:
    print("No change")
