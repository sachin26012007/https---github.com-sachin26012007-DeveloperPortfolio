import json
from pathlib import Path
from urllib.request import Request, urlopen

url = "https://jsonplaceholder.typicode.com/users/1"
request = Request(url, headers={"User-Agent": "DeveloperPortfolio/1.0"})
with urlopen(request, timeout=20) as response:
    data = json.loads(response.read().decode("utf-8"))

output = Path(__file__).with_name("api_response.json")
output.write_text(json.dumps(data, indent=2), encoding="utf-8")
print(f"Saved API response to {output}")
