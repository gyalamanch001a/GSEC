
import boto3, os
s3 = boto3.client("s3")
VAULT_BUCKET = os.environ["VAULT_BUCKET"]

def upload_vault(user_id, version, vault_bytes):
    s3_key = f"vaults/{user_id}/{version}.bin"
    s3.put_object(Bucket=VAULT_BUCKET, Key=s3_key, Body=vault_bytes, ServerSideEncryption="AES256")
    return s3_key

def download_vault(user_id, version):
    s3_key = f"vaults/{user_id}/{version}.bin"
    return s3.get_object(Bucket=VAULT_BUCKET, Key=s3_key)["Body"].read()
