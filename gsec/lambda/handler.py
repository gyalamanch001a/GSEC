
import json, base64
from utils import upload_vault, download_vault

def handler(event, context):
    try:
        route = event.get("requestContext", {}).get("http", {}).get("path", "")
        body = json.loads(event.get("body", "{}"))
        user_id = event["requestContext"]["authorizer"]["claims"]["sub"]
        if route.endswith("/vault/upload"):
            version = body["version"]
            vault_bytes = base64.b64decode(body["vault"])
            s3_key = upload_vault(user_id, version, vault_bytes)
            return {"statusCode":200,"body":json.dumps({"status":"uploaded","s3_key":s3_key})}
        elif route.endswith("/vault/download"):
            version = body["version"]
            vault_bytes = download_vault(user_id, version)
            encoded = base64.b64encode(vault_bytes).decode()
            return {"statusCode":200,"body":json.dumps({"vault":encoded})}
        return {"statusCode":404,"body":"Not Found"}
    except Exception as e:
        return {"statusCode":500,"body":json.dumps({"error":str(e)})}
