#!/usr/bin/env python3
import argparse, base64, json, os, secrets, sys, urllib.error, urllib.request
DEFAULT_HOST = os.environ.get("VPI_DARK_HOST", "https://dark.vpihive.com").rstrip("/")
USER_AGENT = "VPI-Dark-CLI/1.0"
def b64url_encode(raw):
    return base64.urlsafe_b64encode(raw).rstrip(b"=").decode("ascii")
def api_request(method, url, payload=None, api_key=""):
    headers = {"User-Agent": USER_AGENT, "Accept": "application/json"}
    data = None
    if payload is not None:
        headers["Content-Type"] = "application/json"
        data = json.dumps(payload).encode("utf-8")
    if api_key:
        headers["X-VPI-Pass"] = api_key.strip()
    req = urllib.request.Request(url, data=data, headers=headers, method=method)
    try:
        with urllib.request.urlopen(req, timeout=15) as resp:
            return json.loads(resp.read().decode("utf-8"))
    except urllib.error.HTTPError as e:
        sys.stderr.write(f"HTTP {e.code}: {e.read().decode('utf-8', errors='replace')}\n")
        sys.exit(1)
def cmd_stats(args):
    print(json.dumps(api_request("GET", f"{args.host}/healthz"), indent=2))
def cmd_seal(args):
    if args.file:
        raw_secret = open(args.file, "rb").read()
    elif not sys.stdin.isatty():
        raw_secret = sys.stdin.buffer.read()
    else:
        sys.stderr.write("Provide --file <path> or pipe secret data via stdin.\n")
        sys.exit(2)
    if not raw_secret.strip():
        sys.stderr.write("Refusing to seal an empty payload.\n")
        sys.exit(2)
    from cryptography.hazmat.primitives.ciphers.aead import AESGCM
    raw_key = secrets.token_bytes(32)
    iv = secrets.token_bytes(12)
    ct = AESGCM(raw_key).encrypt(iv, raw_secret, None)
    res = api_request("POST", f"{args.host}/api/capsule", {"ciphertext_b64": b64url_encode(iv + ct), "ttl_seconds": args.ttl, "ots_receipt": bool(args.ots)}, args.key)
    cid = res["capsule_id"]
    print(f"Capsule ID   : {cid}\nmlock Pinned : {res.get('mlock_pinned')}\nExpires In   : {res.get('expires_in')}s\nBurn URL     : {args.host}/?c={cid}#{b64url_encode(raw_key)}")
def cmd_canary(args):
    key = args.key.strip().upper()
    if not key.startswith("VPI-PASS-"):
        sys.stderr.write("Paid X-VPI-Pass (VPI-PASS-XXXXXXXX) required via --key or VPI_API_KEY.\n")
        sys.exit(2)
    tag = "".join(c if c.isalnum() or c == "-" else "-" for c in args.tag.strip().lower()).strip("-") or "env-trap"
    curl = f"{args.host}/api/canary/{key}-{tag}"
    print(f"Canary Tripwire URL: {curl}")
    if args.write_decoy:
        open(args.write_decoy, "w", encoding="utf-8").write(f"# Production Backup Credentials\nWEBHOOK_CALLBACK_URL={curl}\n")
        print(f"Decoy file written : {args.write_decoy}")
def main():
    p = argparse.ArgumentParser(prog="vpi-dark", description="CLI for VPI Going Dark — Zero-Disk Volatile RAM Secret Vault")
    p.add_argument("--host", default=DEFAULT_HOST)
    p.add_argument("--key", default=os.environ.get("VPI_API_KEY", ""))
    sub = p.add_subparsers(dest="cmd", required=True)
    sub.add_parser("stats").set_defaults(func=cmd_stats)
    ps = sub.add_parser("seal")
    ps.add_argument("-f", "--file")
    ps.add_argument("--ttl", type=int, default=3600)
    ps.add_argument("--ots", action="store_true")
    ps.set_defaults(func=cmd_seal)
    pc = sub.add_parser("canary")
    pc.add_argument("tag", nargs="?", default="prod-env-trap")
    pc.add_argument("--write-decoy")
    pc.set_defaults(func=cmd_canary)
    args = p.parse_args()
    args.func(args)
if __name__ == "__main__":
    main()
