"""ShopLink's API and its one page. All settings come from environment variables, so the image is the same everywhere."""
import os
import socket
import uuid

import boto3
from flask import Flask, jsonify, request

app = Flask(__name__)
table = boto3.resource("dynamodb", region_name=os.environ.get("AWS_REGION", "us-east-1")).Table(os.environ["TABLE"])

PAGE = """<!doctype html><title>ShopLink</title><h1>ShopLink</h1>
<form id="f"><input name="title" placeholder="Item" required> <input name="price" type="number" min="0" placeholder="Price" required> <button>Add</button></form>
<ul id="items"></ul><p>Answered by <b id="server"></b></p>
<script>
const show = async () => {
  const r = await fetch('/api/items'), d = await r.json();
  items.replaceChildren(...d.items.map((x) => Object.assign(document.createElement('li'), { textContent: x.title + ': ' + x.price + ' USD' })));
  server.textContent = d.server;
};
f.onsubmit = async (e) => {
  e.preventDefault();
  await fetch('/api/items', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(Object.fromEntries(new FormData(f))) });
  f.reset(); show();
};
show();
</script>"""


@app.get("/")
def page():
    return PAGE


@app.get("/health")
def health():
    """The load balancer asks this every 15 seconds. It does not use the database: a slow table must not remove every server."""
    return "ok"


@app.get("/api/items")
def list_items():
    items = table.scan(Limit=50)["Items"]
    return jsonify({"items": sorted(items, key=lambda x: x["title"]), "server": socket.gethostname()})


@app.post("/api/items")
def add_item():
    body = request.get_json(silent=True) or {}
    title, price = str(body.get("title", "")).strip(), str(body.get("price", "")).strip()
    if not title or not price.isdigit():
        return jsonify({"error": "title and a whole-number price are required"}), 400
    item = {"id": str(uuid.uuid4()), "title": title[:80], "price": price}
    table.put_item(Item=item)
    return jsonify(item), 201
