"""HTTP request helpers for locally configured benchmark services."""

import base64
import json
import ssl
from urllib.parse import urlparse
from urllib.request import build_opener, HTTPSHandler, ProxyHandler, Request


def client(url, *, ca=None, username=None, password=None):
    address = urlparse(url)
    if address.scheme not in {"http", "https"} or not address.hostname or address.username:
        raise ValueError("Provide a benchmark URL without embedded credentials.")
    if (username is None) != (password is None):
        raise ValueError("When using basic authentication, provide both the username and password.")
    if username and address.scheme == "http" and address.hostname not in {"127.0.0.1", "localhost", "::1"}:
        raise ValueError("For authenticated connections outside loopback, use HTTPS.")
    context = ssl.create_default_context(cafile=ca)
    opener = build_opener(ProxyHandler({}), HTTPSHandler(context=context))

    def request(method, path, body=None, ndjson=False):
        if not path.startswith("/"):
            raise ValueError("Use an absolute API path.")
        content = None if body is None else body if ndjson else json.dumps(body).encode("utf-8")
        headers = {"Content-Type": "application/x-ndjson" if ndjson else "application/json"}
        if username is not None:
            token = base64.b64encode(f"{username}:{password}".encode()).decode()
            headers["Authorization"] = "Basic " + token
        with opener.open(Request(url.rstrip("/") + path, method=method, data=content, headers=headers), timeout=30) as response:
            return json.load(response)

    return request
